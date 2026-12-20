import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part1

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

opaque balancedDiagonalRowRestrictsToSquare (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_predecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring _v3_predecessor _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_predecessor _v3_predecessor) (packedBalancedSecondCycle _v1_K _v2_ring
    _v3_predecessor _v3_predecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_predecessor _v3_predecessor) (packedBalancedSecondCycle _v1_K _v2_ring
    _v3_predecessor _v3_predecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v3_predecessor _v3_predecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_predecessor _v3_predecessor) (packedBalancedSecondCycle _v1_K _v2_ring
    _v3_predecessor _v3_predecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_predecessor _v3_predecessor) (packedBalancedSecondCycle _v1_K _v2_ring
    _v3_predecessor _v3_predecessor)) (packedBalancedThirdCycle _v1_K _v2_ring _v3_predecessor _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)) (balancedThreeCyclesRestrictToMatrixMultiplication
    _v1_K _v2_ring _v3_predecessor) (balancedThreeCyclesRestrictToMatrixMultiplication _v1_K _v2_ring _v3_predecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.SquareProducts.squareProductRestriction
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_predecessor)))

opaque discardZeroCopyRows (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_length)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_rows (fun (_v5_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_length)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_rows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v6_trialBound)),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPackedConvolutions _v1_K _v2_ring _v6_trialBound _v7_rows (fun (_v8_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_trialBound)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v9_rows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v10_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_previousTrial : (∀ (_v11_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v10_previousTrialBound)),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPackedConvolutions _v1_K _v2_ring _v10_previousTrialBound _v11_rows (fun (_v12_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previousTrialBound)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (fun
    (_v14_rows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (mixedPackedConvolutions _v1_K _v2_ring _v10_previousTrialBound (fun (_v15_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previousTrialBound)) => (_v14_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previousTrialBound _v15_tailIndex))) (fun (_v16_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previousTrialBound)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (mixedPackedConvolutions _v1_K _v2_ring _v10_previousTrialBound (fun (_v17_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previousTrialBound)) => (_v14_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previousTrialBound _v17_tailIndex))) (fun (_v18_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previousTrialBound)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v13_previousTrial (fun (_v19_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_previousTrialBound)) =>
    (_v14_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v10_previousTrialBound _v19_tailIndex)))))
    (discardRightUnitOfPackedTensor _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    _v3_length) _v4_rows)

theorem evenExponentEqualsPowerOfSquare (_v1_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_copies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_copies)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side)
    _v2_copies)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_trialBound)) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_side _v1_side) _v3_trialBound))) rfl (fun (_v4_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (fun (_v5_previousTrial : ((rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v4_previousTrialBound)) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_side _v1_side) _v4_previousTrialBound))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_previousTrialBound)) _v1_side) _v1_side) (fun (_v6_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_previousTrialBound))) _v6_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v4_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v7_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_previousTrialBound))) _v7_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_previousTrialBound)) (fun (_v8_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side _v8_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_previousTrialBound)) _v1_side) _v1_side) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v4_previousTrialBound))) _v1_side) (fun (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v9_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v1_side (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v4_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_previousTrialBound)) _v1_side) _v1_side) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_previousTrialBound))) (fun (_v10_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_previousTrialBound))) _v1_side)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_rewriteNatural _v1_side))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v4_previousTrialBound)) _v1_side) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v1_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v4_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_previousTrialBound)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side) _v4_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side)) (fun (_v11_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_previousTrialBound)) _v1_side) _v1_side) _v11_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side)) (fun (_v12_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_previousTrialBound)) _v1_side) _v1_side) _v12_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v4_previousTrialBound)) _v1_side _v1_side) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side)
    _v4_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v4_previousTrialBound)) (fun (_v13_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_side (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v13_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side)
    _v4_previousTrialBound) _v5_previousTrial)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_previousTrialBound)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_previousTrialBound)) (fun (_v14_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v14_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_previousTrialBound)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side) _v4_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_side _v1_side) _v4_previousTrialBound)))))) _v2_copies)

opaque foldPackedSquareCopies (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_copies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v1_K _v2_ring _v3_side) _v4_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v4_copies))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v1_K _v2_ring _v3_side) _v5_trialBound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v5_trialBound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.SquareProducts.squareUnitRestriction
    _v1_K _v2_ring) (fun (_v6_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_previousTrial :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v1_K _v2_ring _v3_side) _v6_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v6_previousTrialBound)))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v6_previousTrialBound) _v3_side) (fun (_v8_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v3_side) _v6_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_side))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v8_rewriteNatural)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v1_K _v2_ring _v3_side) _v6_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_side))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v6_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_side))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side
    _v6_previousTrialBound) _v3_side))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_side)
    _v6_previousTrialBound) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v6_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_side)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_side)
    _v7_previousTrial
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v3_side)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.SquareProducts.squareProductRestriction
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side _v6_previousTrialBound) _v3_side))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previousTrialBound)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previousTrialBound)) (fun (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousTrialBound)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_side
    _v6_previousTrialBound) _v3_side) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v3_side _v6_previousTrialBound)))))
    _v4_copies)

opaque liftTheActualRestrictionThroughCopies (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_sourceRow : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_targetRow :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_copies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_rowRestriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v3_sourceRow _v4_targetRow)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring _v3_sourceRow _v5_copies) (packedCopies _v1_K _v2_ring _v4_targetRow _v5_copies)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring _v3_sourceRow _v7_trialBound) (packedCopies _v1_K _v2_ring _v4_targetRow _v7_trialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v8_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_previousTrial :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring _v3_sourceRow _v8_previousTrialBound) (packedCopies _v1_K _v2_ring _v4_targetRow
    _v8_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring _v3_sourceRow _v8_previousTrialBound) (packedCopies _v1_K _v2_ring _v4_targetRow
    _v8_previousTrialBound) _v3_sourceRow _v4_targetRow _v9_previousTrial _v6_rowRestriction))) _v5_copies)

theorem positiveSideIsSuccessorOfPredecessor (_v1_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_positive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_side)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v1_side)) = _v1_side) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v4_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_trialBound)), ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v3_trialBound)) = _v3_trialBound))) (fun (_v5_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_positive))))
    (fun (_v6_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_previousTrial : (∀ (_v7_positive
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_previousTrialBound)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v6_previousTrialBound)) = _v6_previousTrialBound))) => (fun (_v9_positive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_previousTrialBound))) => rfl))) _v1_side) _v2_positive)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropProductArithmetic

theorem mul_one (_v1_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) = _v1_value) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_value) (fun
    (_v2_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_endpoint)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    _v1_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_value (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v1_value))

theorem product_one_array (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v2_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v3_length (fun
    (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl (fun
    (_v5_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v7_induction :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v5_previous (fun
    (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v5_previous (fun
    (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v9_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v5_previous (fun
    (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v9_endpoint)) (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v5_previous (fun
    (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_induction)))
    _v1_bound)

theorem product_pointwise_equal (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v3_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound))
    (_v5_equalities : ((∀ (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)), ((_v2_left _v4_index) =
    (_v3_right _v4_index))) : Prop)) :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound _v2_left)
    = (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound
    _v3_right)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v7_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v6_length)), ((∀ (_v8_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_length)), ((∀ (_v10_equalities : ((∀ (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_length)), ((_v7_left _v9_index) = (_v8_right _v9_index))) : Prop)),
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v6_length _v7_left)
    = (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v6_length
    _v8_right))) : Prop)) : Prop)) : Prop)) (fun (_v11_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v12_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v14_equalities : ((∀ (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((_v11_left
    _v13_index) = (_v12_right _v13_index))) : Prop)) => rfl))) (fun (_v15_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v20_induction : ((∀ (_v16_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_previous)), ((∀
    (_v17_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v15_previous)), ((∀ (_v19_equalities : ((∀ (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)),
    ((_v16_left _v18_index) = (_v17_right _v18_index))) : Prop)),
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v15_previous
    _v16_left) = (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    _v15_previous _v17_right))) : Prop)) : Prop)) : Prop)) => (fun (_v21_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous))) => (fun (_v22_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous))) => (fun (_v24_equalities : ((∀ (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previous))),
    ((_v21_left _v23_index) = (_v22_right _v23_index))) : Prop)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previous)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    _v15_previous (fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v25_index))))) (fun (_v26_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v21_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previous)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    _v15_previous (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v27_index))))) _v26_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v21_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previous)) (fun (_v28_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v21_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v15_previous (fun
    (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v29_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v28_endpoint
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v15_previous (fun
    (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v30_index))))))) rfl (_v22_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous)) (_v24_equalities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (_v22_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previous))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v15_previous (fun
    (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v31_index))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v15_previous (fun
    (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v32_index)))) (fun (_v33_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previous)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    _v15_previous (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v34_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previous)) _v33_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v15_previous (fun
    (_v35_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v35_index)))) (_v20_induction (fun (_v36_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v21_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v36_index))) (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v22_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v37_index))) (fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previous)) => (_v24_equalities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previous _v38_index))))))))))) _v1_bound) _v2_left _v3_right
    _v5_equalities)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropProductArithmetic

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

theorem scheduleProductOfOnlyFirstActiveRow (_v1_tailLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_tailLength))) (_v4_tailOne : ((∀ (_v3_tailPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_tailLength)), ((_v2_weights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_tailLength _v3_tailPosition)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) : Prop)) :
    ((scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_tailLength) _v2_weights) = (_v2_weights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_tailLength))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v2_weights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_tailLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v5_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v2_weights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_tailLength)) (scheduleProduct _v1_tailLength (fun (_v6_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_tailLength)) => (_v2_weights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_tailLength _v6_tailIndex))))) _v5_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct _v1_tailLength (fun (_v7_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_tailLength)) => (_v2_weights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_tailLength _v7_tailIndex)))) (fun (_v8_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v2_weights (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_tailLength)) (scheduleProduct _v1_tailLength (fun (_v9_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_tailLength)) => (_v2_weights (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_tailLength _v9_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v2_weights (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_tailLength)) _v8_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (scheduleProduct _v1_tailLength (fun (_v10_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_tailLength)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v11_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct _v1_tailLength (fun (_v12_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_tailLength)) => (_v2_weights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_tailLength _v12_tailIndex)))) _v11_rewriteNatural))
    (CropProductArithmetic.product_pointwise_equal _v1_tailLength (fun (_v13_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_tailLength)) => (_v2_weights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_tailLength _v13_tailIndex))) (fun (_v14_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_tailLength)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_tailOne) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (CropProductArithmetic.product_one_array _v1_tailLength))) (_v2_weights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_tailLength)) (CropProductArithmetic.mul_one (_v2_weights
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_tailLength))))

theorem unitNaturalsHaveUnitPower (_v1_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_exponent) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v2_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_trialBound)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl (fun
    (_v3_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v4_previousTrial :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_previousTrialBound) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v5_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_previousTrialBound)) _v5_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_previousTrialBound) (fun (_v6_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_rewriteNatural)) (CropProductArithmetic.mul_one (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v3_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_previousTrial)))) _v1_exponent)

def initialCatalyticPrefixDataAtBlockAtOrder (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type)
    (_v3_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v4_order _v5_steps))
    (_v7_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v8_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v9_allocation : (PrefixAllocation _v5_steps _v1_block (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v8_multiplicities)) (_v10_initialPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : (CatalyticPrefixDataAtBlockAtOrder _v1_block _v2_K _v3_ring
    _v4_order _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v6_recipe _v8_multiplicities) :=
  ((fun (_v11_theInitialCertificateBeforeItIsReindexed : (CatalyticPrefixDataAtBlockAtOrder _v1_block _v2_K _v3_ring _v4_order
    _v5_steps rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v6_recipe _v8_multiplicities)) => ((fun
    (_v12_theReindexedCertificateWithItsVisibleNumericHead : (CatalyticPrefixDataAtBlockAtOrder _v1_block _v2_K _v3_ring _v4_order
    _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) _v6_recipe _v8_multiplicities)) => _v12_theReindexedCertificateWithItsVisibleNumericHead) (PSigma.mk
    (PSigma.fst _v11_theInitialCertificateBeforeItIsReindexed) (PSigma.mk (PSigma.fst (PSigma.snd
    _v11_theInitialCertificateBeforeItIsReindexed)) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd
    _v11_theInitialCertificateBeforeItIsReindexed))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v13_transportedInput :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v14_geometry : (MixedCatalyticGeometryAtBlock _v1_block
    _v2_K _v3_ring (PSigma.fst _v4_order) _v5_steps _v13_transportedInput (PSigma.fst
    _v11_theInitialCertificateBeforeItIsReindexed) (PSigma.fst (PSigma.snd _v11_theInitialCertificateBeforeItIsReindexed))
    (PSigma.fst (PSigma.snd (PSigma.snd _v11_theInitialCertificateBeforeItIsReindexed))) (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) _v8_multiplicities))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v15_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v15_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v15_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    _v11_theInitialCertificateBeforeItIsReindexed))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v13_transportedInput))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v16_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v16_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v16_position)))))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v11_theInitialCertificateBeforeItIsReindexed))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v17_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v10_initialPosition)))))))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.mk (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.mk (fun (_v18_stage :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) _v8_multiplicities)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) _v8_multiplicities)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) _v8_multiplicities)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) _v8_multiplicities)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) _v8_multiplicities)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (packedProductSwap _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) _v8_multiplicities)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (discardRightUnitOfPackedTensor _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) _v8_multiplicities)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) _v8_multiplicities)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
    _v3_ring (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) _v8_multiplicities) (packedCopies _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
    _v3_ring (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) _v8_multiplicities)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring (packedCopies
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (packedCopies
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring (packedCopies _v2_K _v3_ring (packedBalancedRow _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (packedCopies _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (mixedPackedConvolutions _v2_K _v3_ring _v5_steps (fun
    (_v19_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v19_tailIndex))) (fun (_v20_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v20_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (liftTheActualRestrictionThroughCopies _v2_K _v3_ring (packedBalancedRow _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (fun (_v21_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v2_K _v3_ring
    (packedBalancedRow _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) _v21_rewriteNatural)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (fun (_v22_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v2_K _v3_ring
    (packedBalancedRow _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v22_rewriteNatural _v22_rewriteNatural))))
    (balancedDiagonalRowRestrictsToSquare _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (positiveSideIsSuccessorOfPredecessor
    (PSigma.fst ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (And.left ((And.left
    (PSigma.snd _v6_recipe)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (fun (_v23_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v23_rewriteNatural))) rfl (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (fun (_v24_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v24_rewriteNatural
    (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))))) rfl
    (PSigma.fst ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst _v4_order) (fun (_v25_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst
    (PSigma.snd ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))
    _v25_rewriteNatural)) (And.left (And.right (And.right (PSigma.snd _v6_recipe)))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (fun (_v26_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v26_rewriteNatural
    (PSigma.fst ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) rfl (PSigma.fst
    _v4_order) (And.left (And.right (PSigma.snd _v6_recipe)))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
    _v3_ring (mixedPackedConvolutions _v2_K _v3_ring _v5_steps (fun (_v27_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v27_tailIndex))) (fun (_v28_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v28_tailIndex)))) (mixedPackedConvolutions _v2_K _v3_ring
    _v5_steps (fun (_v29_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v29_tailIndex))) (fun (_v30_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (mixedPackedCopiesRespectEachRowCount _v2_K _v3_ring _v5_steps (fun (_v31_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v31_tailIndex))) (fun (_v32_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v32_tailIndex))) (fun (_v33_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v34_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => ((And.right _v9_allocation)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v34_row) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v35_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v35_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v5_steps _v34_row)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_steps
    _v34_row)) (fun (_v36_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v36_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_steps _v34_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_steps
    _v34_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v34_row)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v5_steps _v34_row)) (fun (_v37_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v37_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v5_steps _v34_row)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_steps _v34_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fsucc _v5_steps _v34_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (fun (_v38_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v38_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v10_initialPosition)))))) (discardZeroCopyRows _v2_K _v3_ring _v5_steps (fun (_v39_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v39_tailIndex)))))) (discardRightUnitOfPackedTensor _v2_K
    _v3_ring (packedCopies _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (foldPackedSquareCopies _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.mk
    (fun (_v40_stage : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v1_block))) _v40_stage)) (And.intro
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (And.intro
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (And.left ((And.left (PSigma.snd
    _v6_recipe)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (And.left ((And.left (PSigma.snd
    _v6_recipe)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (And.intro
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v41_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v41_rewriteNatural)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_block) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_block) (fun
    (_v42_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v42_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_block))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_mul _v1_block)))))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (fun (_v43_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v43_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v44_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v44_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v44_row)))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v45_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v45_rewriteNatural))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (fun (_v46_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) _v46_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v47_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v48_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v48_rewriteNatural)) (CropProductArithmetic.mul_one
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (CropProductArithmetic.mul_one
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v49_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v49_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v49_row))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v50_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v50_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v50_row))))) (fun (_v51_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v51_rewriteNatural (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v52_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v52_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v52_row))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (fun (_v53_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v54_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v54_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v54_row))))) _v53_rewriteNatural)) (scheduleProductOfOnlyFirstActiveRow _v5_steps (fun (_v55_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v55_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v55_row)))) (fun (_v56_i : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v56_i)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v57_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v56_i)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v56_i)))) _v57_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v56_i)) (fun (_v58_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v56_i)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v56_i))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v56_i)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v58_rewriteNatural)))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((And.right _v9_allocation)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v56_i) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v59_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v59_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v5_steps _v56_i)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_steps
    _v56_i)) (fun (_v60_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v60_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_steps _v56_i)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_steps
    _v56_i))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v56_i)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v5_steps _v56_i)) (fun (_v61_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v61_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v5_steps _v56_i)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_steps _v56_i))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fsucc _v5_steps _v56_i)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (fun (_v62_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v62_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v10_initialPosition))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_zero (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps
    _v56_i))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (fun (_v63_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) _v63_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (fun (_v64_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v64_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (And.left
    (And.right (And.right (And.right (And.right (PSigma.snd _v6_recipe)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (unitNaturalsHaveUnitPower (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v65_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v65_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v65_row))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v66_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v66_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v66_row))))) (fun (_v67_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v67_rewriteNatural (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v68_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v68_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v68_row))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (fun (_v69_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v70_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v70_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v70_row))))) _v69_rewriteNatural)) (scheduleProductOfOnlyFirstActiveRow _v5_steps (fun (_v71_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v71_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v71_row)))) (fun (_v72_i : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_steps)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v72_i)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v73_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v72_i)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v72_i)))) _v73_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v72_i)) (fun (_v74_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v72_i)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v72_i))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v72_i)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v74_rewriteNatural)))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((And.right _v9_allocation)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v72_i) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v75_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v75_rewriteNatural) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v5_steps _v72_i)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_steps
    _v72_i)) (fun (_v76_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v76_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_steps _v72_i)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_steps
    _v72_i))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps _v72_i)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v5_steps _v72_i)) (fun (_v77_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v77_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v5_steps _v72_i)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_steps _v72_i))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fsucc _v5_steps _v72_i)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (fun (_v78_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v78_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v10_initialPosition))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_zero (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v5_steps
    _v72_i))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst
    ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (fun (_v79_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) _v79_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (fun (_v80_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v80_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))))) rfl (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst _v4_order) (fun (_v81_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))))
    _v81_rewriteNatural)) (And.left (And.right (And.right (And.right (PSigma.snd _v6_recipe))))) (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (fun (_v82_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v82_rewriteNatural
    (PSigma.fst ((PSigma.fst _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))) rfl (PSigma.fst
    _v4_order) (And.left (And.right (PSigma.snd _v6_recipe)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (PSigma.fst ((PSigma.fst _v6_recipe)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps)))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (evenExponentEqualsPowerOfSquare (PSigma.fst ((PSigma.fst
    _v6_recipe) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))) (_v8_multiplicities
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v5_steps))))))))))))

def mixedPrefixInput (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_prefix :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_mixedSource :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v3_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v6_mixedSource (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v4_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v5_catalystSide))))

theorem positiveNaturalBasePowerIsMonotone (_v1_base : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_positive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_base)) (_v3_lowerExponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_upperExponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_comparison : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_lowerExponent _v4_upperExponent)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v3_lowerExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v4_upperExponent)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_lowerExponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v8_exponentComparison :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v7_lowerExponent _v6_trialBound)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v7_lowerExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v6_trialBound))))) (fun (_v9_lowerExponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun
    (_v10_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v11_order :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_trialBound rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v10_trialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v12_order :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v13_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previousTrial : (∀ (_v14_order :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v13_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v13_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (fun
    (_v16_order : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero _v13_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound) _v16_order)))))) _v9_lowerExponent)) (fun (_v17_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v20_previousTrial : (∀ (_v18_lowerExponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v19_exponentComparison :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v18_lowerExponent _v17_previousTrialBound)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v18_lowerExponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v17_previousTrialBound))))) => (fun
    (_v21_lowerExponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v22_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v23_order : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v22_trialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v22_trialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))))) (fun (_v24_order :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v25_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v25_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) _v2_positive)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v26_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v26_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_zero _v1_base)))) (fun (_v27_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v29_previousTrial : (∀ (_v28_order :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v27_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v27_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))))) => (fun (_v30_order :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v27_previousTrialBound) _v1_base) (fun (_v31_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v31_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v17_previousTrialBound) _v1_base) (fun (_v32_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v27_previousTrialBound) _v1_base) _v32_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v27_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base _v17_previousTrialBound) _v1_base _v1_base
    (_v20_previousTrial _v27_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    _v27_previousTrialBound _v17_previousTrialBound _v30_order)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    _v1_base)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound)) (fun (_v33_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v33_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v17_previousTrialBound) _v1_base) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v1_base _v17_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v27_previousTrialBound)) (fun (_v34_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v34_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v1_base (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_previousTrialBound)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_base
    _v27_previousTrialBound) _v1_base) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v1_base
    _v27_previousTrialBound)))))) _v21_lowerExponent)))) _v4_upperExponent) _v3_lowerExponent _v5_comparison)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.PrefixMonotonicity

opaque packedDiagonalMonotone (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_sourceSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_targetSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v4_targetSize _v3_sourceSize)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_sourceSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v4_targetSize)) :=
  ((fun (_v8_inclusion : (PSigma (fun (_v7_embedding : (∀ (_v6_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_targetSize)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Injective (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSize)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceSize) _v7_embedding)))) => ((fun (_v11_deltaPreserved : ((∀
    (_v9_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSize)), ((∀ (_v10_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSize)), ((rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v4_targetSize _v9_left _v10_right) = (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    _v3_sourceSize ((PSigma.fst _v8_inclusion) _v9_left) ((PSigma.fst _v8_inclusion) _v10_right)))) : Prop)) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v3_sourceSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v4_targetSize) (PSigma.fst _v8_inclusion) (PSigma.fst _v8_inclusion) (PSigma.fst _v8_inclusion) (fun (_v12_x :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSize)) => (fun (_v13_y :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSize)) => (fun (_v14_z :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSize)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion) _v12_x) ((PSigma.fst _v8_inclusion) _v13_y))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion) _v12_x)
    ((PSigma.fst _v8_inclusion) _v14_z))) (fun (_v15_endpoint : _v1_K) => (@Eq _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_targetSize) _v12_x _v13_y _v14_z)
    _v15_endpoint)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v4_targetSize _v12_x _v13_y)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v4_targetSize _v12_x _v14_z)) (fun (_v16_endpoint :
    _v1_K) => (@Eq _v1_K ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v4_targetSize) _v12_x _v13_y
    _v14_z) _v16_endpoint))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_K _v2_ring
    _v4_targetSize _v12_x _v13_y _v14_z) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion) _v12_x)
    ((PSigma.fst _v8_inclusion) _v13_y)) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize
    ((PSigma.fst _v8_inclusion) _v12_x) ((PSigma.fst _v8_inclusion) _v14_z))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v4_targetSize _v12_x _v13_y) (fun (_v17_endpoint :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v4_targetSize _v12_x _v13_y)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v4_targetSize _v12_x _v14_z))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v17_endpoint
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion) _v12_x)
    ((PSigma.fst _v8_inclusion) _v14_z))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v4_targetSize _v12_x _v14_z) (fun (_v18_endpoint : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v4_targetSize _v12_x _v13_y) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    _v4_targetSize _v12_x _v14_z)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v4_targetSize _v12_x _v13_y) _v18_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion) _v12_x)
    ((PSigma.fst _v8_inclusion) _v14_z)) (_v11_deltaPreserved _v12_x _v14_z))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion) _v12_x)
    ((PSigma.fst _v8_inclusion) _v13_y)) (_v11_deltaPreserved _v12_x _v13_y)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_sourceSize) ((PSigma.fst _v8_inclusion) _v12_x)
    ((PSigma.fst _v8_inclusion) _v13_y) ((PSigma.fst _v8_inclusion) _v14_z)) (@Eq.ndrec _v1_K
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_sourceSize) ((PSigma.fst _v8_inclusion) _v12_x)
    ((PSigma.fst _v8_inclusion) _v13_y) ((PSigma.fst _v8_inclusion) _v14_z)) (fun (_v19_endpoint : _v1_K) => (@Eq _v1_K
    _v19_endpoint ((rdpc.MatrixMultiplicationExponent.TensorCalculus.diagonal _v1_K _v2_ring _v3_sourceSize) ((PSigma.fst
    _v8_inclusion) _v12_x) ((PSigma.fst _v8_inclusion) _v13_y) ((PSigma.fst _v8_inclusion) _v14_z)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion) _v12_x) ((PSigma.fst _v8_inclusion) _v13_y))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion) _v12_x)
    ((PSigma.fst _v8_inclusion) _v14_z)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.WeightedDiagonal.diagonal_as_deltas _v1_K _v2_ring
    _v3_sourceSize ((PSigma.fst _v8_inclusion) _v12_x) ((PSigma.fst _v8_inclusion) _v13_y) ((PSigma.fst _v8_inclusion)
    _v14_z))))))))) (fun (_v20_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSize)) => (fun (_v21_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSize)) => (Or.elim
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual_cases _v4_targetSize _v20_left _v21_right) (fun
    (_v22_equalCoordinates : (_v20_left = _v21_right)) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring) (fun (_v23_endpoint : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v4_targetSize _v20_left _v21_right) _v23_endpoint)) ((And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_K _v2_ring _v4_targetSize _v20_left _v21_right))
    _v22_equalCoordinates) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize ((PSigma.fst
    _v8_inclusion) _v20_left) ((PSigma.fst _v8_inclusion) _v21_right)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion) _v20_left)
    ((PSigma.fst _v8_inclusion) _v21_right)) (fun (_v24_endpoint : _v1_K) => (@Eq _v1_K _v24_endpoint
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion) _v20_left)
    ((PSigma.fst _v8_inclusion) _v21_right)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) ((And.left
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion)
    _v20_left) ((PSigma.fst _v8_inclusion) _v21_right))) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_targetSize) _v20_left (fun (_v25_endpoint : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_targetSize)) =>
    (((PSigma.fst _v8_inclusion) _v20_left) = ((PSigma.fst _v8_inclusion) _v25_endpoint))) rfl _v21_right
    _v22_equalCoordinates))))) (fun (_v26_differentCoordinates : (((_v20_left = _v21_right) → False) : Prop)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v27_endpoint : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v4_targetSize _v20_left _v21_right) _v27_endpoint))
    ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_K _v2_ring _v4_targetSize _v20_left _v21_right))
    _v26_differentCoordinates) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize ((PSigma.fst
    _v8_inclusion) _v20_left) ((PSigma.fst _v8_inclusion) _v21_right)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion) _v20_left)
    ((PSigma.fst _v8_inclusion) _v21_right)) (fun (_v28_endpoint : _v1_K) => (@Eq _v1_K _v28_endpoint
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_sourceSize ((PSigma.fst _v8_inclusion) _v20_left)
    ((PSigma.fst _v8_inclusion) _v21_right)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    ((And.right (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta_spec _v1_K _v2_ring _v3_sourceSize ((PSigma.fst
    _v8_inclusion) _v20_left) ((PSigma.fst _v8_inclusion) _v21_right))) (fun (_v29_sameImage : (((PSigma.fst _v8_inclusion)
    _v20_left) = ((PSigma.fst _v8_inclusion) _v21_right))) => (_v26_differentCoordinates ((PSigma.snd _v8_inclusion) _v20_left
    _v21_right _v29_sameImage)))))))))))) ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v30_dimension :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v31_larger : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v32_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v30_dimension _v31_larger)), (PSigma (fun
    (_v34_embedding : (∀ (_v33_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_dimension)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v31_larger))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v30_dimension) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v31_larger) _v34_embedding)))))) (fun (_v35_larger : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v36_ordered
    : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v35_larger)) =>
    ((fun (_v38_emptyMap : (∀ (_v37_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_larger))) =>
    ((fun (_v41_typedWitness : (PSigma (fun (_v40_embedding : (∀ (_v39_argument :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_larger))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_larger) _v40_embedding)))) => _v41_typedWitness) (PSigma.mk
    _v38_emptyMap (fun (_v42_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v43_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun
    (_v44_sameImage : ((_v38_emptyMap _v42_left) = (_v38_emptyMap _v43_right))) => (@Empty.elim (_v42_left = _v43_right)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim Empty _v42_left)))))))) (fun (_v45_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v35_larger)
    _v45_coordinate))))) (fun (_v46_smaller : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v51_previous : (∀
    (_v47_larger : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v48_argument :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v46_smaller _v47_larger)), (PSigma (fun (_v50_embedding : (∀
    (_v49_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v46_smaller)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v47_larger))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v46_smaller) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v47_larger)
    _v50_embedding)))))) => (fun (_v52_larger : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v53_dimension :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v54_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_smaller) _v53_dimension)), (PSigma (fun (_v56_embedding : (∀
    (_v55_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v46_smaller))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v53_dimension))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Injective (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_smaller)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v53_dimension) _v56_embedding))))) (fun (_v57_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_smaller) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (@False.elim (PSigma (fun (_v59_embedding : (∀ (_v58_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_smaller))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_smaller))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v59_embedding)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero _v46_smaller
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v46_smaller) _v57_ordered)))) (fun (_v60_smaller : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v64_unusedInduction : (∀ (_v61_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_smaller) _v60_smaller)), (PSigma (fun (_v63_embedding : (∀
    (_v62_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v46_smaller))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v60_smaller))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Injective (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_smaller)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v60_smaller) _v63_embedding))))) => (fun (_v65_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_smaller) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v60_smaller))) => ((fun (_v68_smallerInjection : (PSigma (fun (_v67_embedding : (∀ (_v66_argument :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v46_smaller)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v60_smaller))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Injective (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v46_smaller) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v60_smaller) _v67_embedding)))) => (PSigma.mk (fun
    (_v69_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v46_smaller))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finExtend _v46_smaller _v60_smaller (PSigma.fst
    _v68_smallerInjection) _v69_coordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.finExtend_injective _v46_smaller
    _v60_smaller (PSigma.fst _v68_smallerInjection) (PSigma.snd _v68_smallerInjection)))) (_v51_previous _v60_smaller
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv _v46_smaller _v60_smaller _v65_ordered)))))) _v52_larger))))
    _v4_targetSize) _v3_sourceSize _v5_ordered))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.PrefixMonotonicity

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

opaque liftActualRowMovementUnderThePrefixAndCatalyst (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_inputTensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v4_outputTensor :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v5_oldPrefix :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_newPrefix : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_catalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_prefixOrder : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_oldPrefix _v6_newPrefix)) (_v10_actualMovement :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v3_inputTensor _v4_outputTensor)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPrefixInput _v1_K _v2_ring _v6_newPrefix _v7_diagonalSize _v8_catalystSide _v3_inputTensor) (mixedPrefixInput _v1_K
    _v2_ring _v5_oldPrefix _v7_diagonalSize _v8_catalystSide _v4_outputTensor)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v6_newPrefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v5_oldPrefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring _v3_inputTensor (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v1_K _v2_ring _v8_catalystSide)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    _v4_outputTensor (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v8_catalystSide))) (PrefixMonotonicity.packedDiagonalMonotone _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v6_newPrefix) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v5_oldPrefix) (positiveNaturalBasePowerIsMonotone (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
    _v5_oldPrefix _v6_newPrefix _v9_prefixOrder))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring _v3_inputTensor _v4_outputTensor
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v1_K _v2_ring _v8_catalystSide)) _v10_actualMovement
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K
    _v2_ring _v8_catalystSide)))))

theorem exactCountsForMixedRowMovement (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_originalCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_length)) (_v3_current
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)) (_v4_recipient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)) (_v5_movedCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_length))
    (_v7_countsAgree : ((∀ (_v6_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)), ((_v5_movedCounts _v6_row) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current
    _v2_originalCounts) _v6_row) ((CopyAllocationArithmetic.pointMass _v1_length _v4_recipient (_v2_originalCounts _v3_current))
    _v6_row)))) : Prop)) : (And (((CopyAllocationArithmetic.eraseMass _v1_length _v3_current _v2_originalCounts) _v3_current) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (And ((∀ (_v8_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_length)), (((((_v8_row = _v3_current) → False) : Prop) → (((CopyAllocationArithmetic.eraseMass _v1_length _v3_current
    _v2_originalCounts) _v8_row) = (_v2_originalCounts _v8_row))) : Prop)) : Prop) (And ((_v5_movedCounts _v4_recipient) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current
    _v2_originalCounts) _v4_recipient) (_v2_originalCounts _v3_current))) ((∀ (_v9_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)), (((((_v9_row = _v4_recipient) → False) : Prop) →
    ((_v5_movedCounts _v9_row) = ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current _v2_originalCounts) _v9_row))) :
    Prop)) : Prop)))) :=
  (And.intro (CopyAllocationArithmetic.chooseNatEqual (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length
    _v3_current) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v3_current) rfl) (And.intro (fun (_v10_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)) => (fun (_v11_notSelected : (((_v10_row = _v3_current) → False)
    : Prop)) => (CopyAllocationArithmetic.chooseNatUnequal (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length
    _v10_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v2_originalCounts _v10_row) (fun (_v12_equalOrdinals :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v10_row) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v3_current))) => (_v11_notSelected
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v1_length _v10_row _v3_current _v12_equalOrdinals))))))
    (And.intro (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current _v2_originalCounts) _v4_recipient)
    ((CopyAllocationArithmetic.pointMass _v1_length _v4_recipient (_v2_originalCounts _v3_current)) _v4_recipient)) (fun
    (_v13_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v5_movedCounts _v4_recipient) _v13_rewriteNatural)) (_v7_countsAgree
    _v4_recipient) (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current
    _v2_originalCounts) _v4_recipient) (_v2_originalCounts _v3_current)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((CopyAllocationArithmetic.pointMass _v1_length _v4_recipient
    (_v2_originalCounts _v3_current)) _v4_recipient) (fun (_v14_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current _v2_originalCounts) _v4_recipient)
    ((CopyAllocationArithmetic.pointMass _v1_length _v4_recipient (_v2_originalCounts _v3_current)) _v4_recipient))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current
    _v2_originalCounts) _v4_recipient) _v14_rewriteNatural))) rfl (_v2_originalCounts _v3_current)
    (CopyAllocationArithmetic.chooseNatEqual (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v4_recipient)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v4_recipient) (_v2_originalCounts _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rfl))) (fun (_v15_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)) => (fun (_v16_notReceiving : (((_v15_row = _v4_recipient) →
    False) : Prop)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current
    _v2_originalCounts) _v15_row) ((CopyAllocationArithmetic.pointMass _v1_length _v4_recipient (_v2_originalCounts _v3_current))
    _v15_row)) (fun (_v17_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v5_movedCounts _v15_row) _v17_rewriteNatural)) (_v7_countsAgree _v15_row)
    ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current _v2_originalCounts) _v15_row) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current _v2_originalCounts) _v15_row)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v18_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current
    _v2_originalCounts) _v15_row) ((CopyAllocationArithmetic.pointMass _v1_length _v4_recipient (_v2_originalCounts _v3_current))
    _v15_row)) _v18_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    ((CopyAllocationArithmetic.pointMass _v1_length _v4_recipient (_v2_originalCounts _v3_current)) _v15_row) (fun
    (_v19_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current _v2_originalCounts) _v15_row) ((CopyAllocationArithmetic.pointMass
    _v1_length _v4_recipient (_v2_originalCounts _v3_current)) _v15_row)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current _v2_originalCounts) _v15_row) _v19_rewriteNatural))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (CopyAllocationArithmetic.chooseNatUnequal
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v15_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v4_recipient) (_v2_originalCounts _v3_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v20_equalOrdinals :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v15_row) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v4_recipient))) => (_v16_notReceiving
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v1_length _v15_row _v4_recipient _v20_equalOrdinals)))))
    ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current _v2_originalCounts) _v15_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero ((CopyAllocationArithmetic.eraseMass _v1_length _v3_current
    _v2_originalCounts) _v15_row)))))))))

opaque insertLeftUnitInMixedCopies (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_length)) (_v5_copies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_length)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_rows _v5_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_rows _v5_copies))) :=
  (((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_rows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v6_trialBound)), (∀ (_v8_copies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_trialBound)),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPackedConvolutions _v1_K _v2_ring _v6_trialBound _v7_rows _v8_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (mixedPackedConvolutions _v1_K _v2_ring _v6_trialBound _v7_rows _v8_copies)))))) (fun (_v9_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v10_copies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedDiagonalProductSplit _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v11_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_previousTrial : (∀ (_v12_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v11_previousTrialBound)), (∀
    (_v13_copies : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v11_previousTrialBound)),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPackedConvolutions _v1_K _v2_ring _v11_previousTrialBound _v12_rows _v13_copies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (mixedPackedConvolutions _v1_K _v2_ring _v11_previousTrialBound _v12_rows _v13_copies)))))) => (fun (_v15_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) => (fun (_v16_copies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v11_previousTrialBound (fun (_v17_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) =>
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v17_tailIndex))) (fun
    (_v18_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v18_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))) (mixedPackedConvolutions _v1_K _v2_ring
    _v11_previousTrialBound (fun (_v19_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) =>
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v19_tailIndex))) (fun
    (_v20_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v20_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v11_previousTrialBound (fun (_v21_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) =>
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v21_tailIndex))) (fun
    (_v22_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v22_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v11_previousTrialBound (fun (_v23_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) =>
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v23_tailIndex))) (fun
    (_v24_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v24_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (mixedPackedConvolutions _v1_K _v2_ring _v11_previousTrialBound (fun (_v25_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v25_tailIndex))) (fun (_v26_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v26_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))) (mixedPackedConvolutions _v1_K _v2_ring
    _v11_previousTrialBound (fun (_v27_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) =>
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v27_tailIndex))) (fun
    (_v28_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v28_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v11_previousTrialBound (fun (_v29_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) =>
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v29_tailIndex))) (fun
    (_v30_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v30_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (mixedPackedConvolutions _v1_K _v2_ring _v11_previousTrialBound (fun (_v31_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v31_tailIndex))) (fun (_v32_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v32_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (mixedPackedConvolutions _v1_K _v2_ring _v11_previousTrialBound (fun (_v33_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v33_tailIndex))) (fun (_v34_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v34_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))) (packedCopies _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v11_previousTrialBound (fun (_v35_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) =>
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v35_tailIndex))) (fun
    (_v36_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v36_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (mixedPackedConvolutions _v1_K _v2_ring _v11_previousTrialBound (fun (_v37_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v37_tailIndex))) (fun (_v38_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v38_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))) (_v14_previousTrial (fun (_v39_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v39_tailIndex))) (fun (_v40_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v40_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (mixedPackedConvolutions _v1_K _v2_ring _v11_previousTrialBound (fun (_v41_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v41_tailIndex))) (fun (_v42_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v42_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))) (mixedPackedConvolutions _v1_K _v2_ring
    _v11_previousTrialBound (fun (_v43_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) =>
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v43_tailIndex))) (fun
    (_v44_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v44_tailIndex)))) (mixedPackedConvolutions
    _v1_K _v2_ring _v11_previousTrialBound (fun (_v45_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previousTrialBound)) => (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound
    _v45_tailIndex))) (fun (_v46_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) =>
    (_v16_copies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v46_tailIndex))))
    (packedProductSwap _v1_K _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (mixedPackedConvolutions _v1_K _v2_ring _v11_previousTrialBound (fun (_v47_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v47_tailIndex))) (fun (_v48_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v48_tailIndex)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v15_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound)))))) (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v11_previousTrialBound (fun (_v49_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) =>
    (_v15_rows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v49_tailIndex))) (fun
    (_v50_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) => (_v16_copies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v50_tailIndex)))))))))) _v3_length) _v4_rows)
    _v5_copies)

opaque extractTheSelectedCopiesFromTheMixedTensor (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_recipeRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_length)) (_v5_sourceCopies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_length))
    (_v6_remainingCopies : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_length)) (_v7_selectedRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v8_selectedRowEmptied :
    ((_v6_remainingCopies _v7_selectedRow) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v10_otherRowsUnchanged :
    ((∀ (_v9_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), (((((_v9_row = _v7_selectedRow) → False) :
    Prop) → ((_v6_remainingCopies _v9_row) = (_v5_sourceCopies _v9_row))) : Prop)) : Prop)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_recipeRows _v5_sourceCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v4_recipeRows _v7_selectedRow))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_recipeRows
    _v7_selectedRow))))) (_v5_sourceCopies _v7_selectedRow)) (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_recipeRows
    _v6_remainingCopies))) :=
  (((((((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v11_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v12_recipeRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v11_trialBound)), (∀
    (_v13_sourceCopies : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v11_trialBound)), (∀ (_v14_remainingCopies : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_trialBound)), (∀ (_v15_selectedRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_trialBound)), (∀ (_v16_selectedRowEmptied : ((_v14_remainingCopies
    _v15_selectedRow) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (∀ (_v18_otherRowsUnchanged : ((∀ (_v17_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_trialBound)), (((((_v17_row = _v15_selectedRow) → False) : Prop) →
    ((_v14_remainingCopies _v17_row) = (_v13_sourceCopies _v17_row))) : Prop)) : Prop)),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPackedConvolutions _v1_K _v2_ring _v11_trialBound _v12_recipeRows _v13_sourceCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v12_recipeRows _v15_selectedRow))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd
    (_v12_recipeRows _v15_selectedRow))))) (_v13_sourceCopies _v15_selectedRow)) (mixedPackedConvolutions _v1_K _v2_ring
    _v11_trialBound _v12_recipeRows _v14_remainingCopies)))))))))) (fun (_v19_recipeRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v20_sourceCopies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v21_remainingCopies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v22_selectedRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun
    (_v23_selectedRowEmptied : ((_v21_remainingCopies _v22_selectedRow) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (fun (_v25_otherRowsUnchanged : ((∀ (_v24_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (((((_v24_row = _v22_selectedRow) → False) : Prop) →
    ((_v21_remainingCopies _v24_row) = (_v20_sourceCopies _v24_row))) : Prop)) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPackedConvolutions _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v19_recipeRows
    _v20_sourceCopies) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v19_recipeRows _v22_selectedRow))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd
    (_v19_recipeRows _v22_selectedRow))))) (_v20_sourceCopies _v22_selectedRow)) (mixedPackedConvolutions _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v19_recipeRows _v21_remainingCopies))) _v22_selectedRow))))))) (fun
    (_v26_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v34_previousTrial : (∀ (_v27_recipeRows
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v26_previousTrialBound)), (∀
    (_v28_sourceCopies : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v26_previousTrialBound)), (∀ (_v29_remainingCopies : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v26_previousTrialBound)), (∀ (_v30_selectedRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)), (∀ (_v31_selectedRowEmptied :
    ((_v29_remainingCopies _v30_selectedRow) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (∀
    (_v33_otherRowsUnchanged : ((∀ (_v32_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)),
    (((((_v32_row = _v30_selectedRow) → False) : Prop) → ((_v29_remainingCopies _v32_row) = (_v28_sourceCopies _v32_row))) :
    Prop)) : Prop)), (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K
    _v2_ring (mixedPackedConvolutions _v1_K _v2_ring _v26_previousTrialBound _v27_recipeRows _v28_sourceCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v27_recipeRows _v30_selectedRow))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd
    (_v27_recipeRows _v30_selectedRow))))) (_v28_sourceCopies _v30_selectedRow)) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound _v27_recipeRows _v29_remainingCopies)))))))))) => (fun (_v35_recipeRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_previousTrialBound))) => (fun (_v36_sourceCopies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_previousTrialBound))) => (fun (_v37_remainingCopies :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_previousTrialBound))) => (fun (_v38_selectedRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_previousTrialBound))) => (fun (_v39_selectedRowEmptied : ((_v37_remainingCopies _v38_selectedRow) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v41_otherRowsUnchanged : ((∀ (_v40_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_previousTrialBound))), (((((_v40_row = _v38_selectedRow) → False) : Prop) → ((_v37_remainingCopies _v40_row) =
    (_v36_sourceCopies _v40_row))) : Prop)) : Prop)) => ((xmlSumElim% ((fun (_v42_firstIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound) = _v38_selectedRow)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound) (fun
    (_v43_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_previousTrialBound))) => (∀ (_v44_emptied : ((_v37_remainingCopies
    _v43_replaceCoordinate) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (∀ (_v46_others : ((∀ (_v45_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_previousTrialBound))), (((((_v45_row = _v43_replaceCoordinate) → False) : Prop) → ((_v37_remainingCopies _v45_row) =
    (_v36_sourceCopies _v45_row))) : Prop)) : Prop)),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPackedConvolutions _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_previousTrialBound)
    _v35_recipeRows _v36_sourceCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows _v43_replaceCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd
    (_v35_recipeRows _v43_replaceCoordinate))))) (_v36_sourceCopies _v43_replaceCoordinate)) (mixedPackedConvolutions _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_previousTrialBound) _v35_recipeRows
    _v37_remainingCopies)))))) (fun (_v47_emptied : ((_v37_remainingCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v26_previousTrialBound)) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v49_others : ((∀ (_v48_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_previousTrialBound))), (((((_v48_row = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))
    → False) : Prop) → ((_v37_remainingCopies _v48_row) = (_v36_sourceCopies _v48_row))) : Prop)) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v50_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v51_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v51_tailIndex))) (fun
    (_v52_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v52_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) _v50_rewriteNatural)
    (mixedPackedConvolutions _v1_K _v2_ring _v26_previousTrialBound (fun (_v53_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v53_tailIndex))) (fun (_v54_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v54_tailIndex))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v55_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v55_tailIndex))) (fun
    (_v56_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v56_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v57_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v57_tailIndex))) (fun
    (_v58_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v58_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (mixedPackedConvolutions _v1_K _v2_ring _v26_previousTrialBound (fun (_v59_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v59_tailIndex))) (fun (_v60_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v60_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (packedCopies _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v61_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v61_tailIndex))) (fun
    (_v62_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v62_tailIndex)))) (mixedPackedConvolutions
    _v1_K _v2_ring _v26_previousTrialBound (fun (_v63_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v26_previousTrialBound)) => (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound
    _v63_tailIndex))) (fun (_v64_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v37_remainingCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v64_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))) (mixedPackedCopiesRespectEachRowCount
    _v1_K _v2_ring _v26_previousTrialBound (fun (_v65_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v26_previousTrialBound)) => (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound
    _v65_tailIndex))) (fun (_v66_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v66_tailIndex))) (fun
    (_v67_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v67_tailIndex))) (fun (_v68_tailCountEqual :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v69_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v26_previousTrialBound)) => (_v37_remainingCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v26_previousTrialBound _v69_tailIndex))) _v68_tailCountEqual) (fun (_v70_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v70_rewriteNatural
    ((fun (_v71_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v71_tailIndex))) _v68_tailCountEqual))) rfl
    ((fun (_v72_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v72_tailIndex))) _v68_tailCountEqual)
    (_v49_others (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v68_tailCountEqual) (fun
    (_v73_laterNotHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v68_tailCountEqual) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v26_previousTrialBound _v68_tailCountEqual (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v68_tailCountEqual)
    (fun (_v74_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_previousTrialBound))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_previousTrialBound)) _v74_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v26_previousTrialBound _v68_tailCountEqual))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v26_previousTrialBound) _v73_laterNotHead))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (packedCopies _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v75_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v75_tailIndex))) (fun
    (_v76_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v76_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (mixedPackedConvolutions _v1_K _v2_ring _v26_previousTrialBound (fun (_v77_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v77_tailIndex))) (fun (_v78_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v78_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))) (insertLeftUnitInMixedCopies _v1_K
    _v2_ring _v26_previousTrialBound (fun (_v79_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v26_previousTrialBound)) => (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound
    _v79_tailIndex))) (fun (_v80_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v37_remainingCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v80_tailIndex))))))
    (_v37_remainingCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v37_remainingCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v26_previousTrialBound)) (fun (_v81_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v81_rewriteNatural (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v47_emptied)))) _v38_selectedRow _v42_firstIndex))) ((fun
    (_v83_laterIndex : (PSigma (fun (_v82_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v26_previousTrialBound)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound
    _v82_tailOrdinal) = _v38_selectedRow)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound (PSigma.fst _v83_laterIndex)) (fun
    (_v84_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_previousTrialBound))) => (∀ (_v85_emptied : ((_v37_remainingCopies
    _v84_replaceCoordinate) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (∀ (_v87_others : ((∀ (_v86_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_previousTrialBound))), (((((_v86_row = _v84_replaceCoordinate) → False) : Prop) → ((_v37_remainingCopies _v86_row) =
    (_v36_sourceCopies _v86_row))) : Prop)) : Prop)),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPackedConvolutions _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_previousTrialBound)
    _v35_recipeRows _v36_sourceCopies)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows _v84_replaceCoordinate))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd
    (_v35_recipeRows _v84_replaceCoordinate))))) (_v36_sourceCopies _v84_replaceCoordinate)) (mixedPackedConvolutions _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_previousTrialBound) _v35_recipeRows
    _v37_remainingCopies)))))) (fun (_v88_emptied : ((_v37_remainingCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v26_previousTrialBound (PSigma.fst _v83_laterIndex))) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun
    (_v90_others : ((∀ (_v89_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_previousTrialBound))), (((((_v89_row =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound (PSigma.fst _v83_laterIndex))) → False) :
    Prop) → ((_v37_remainingCopies _v89_row) = (_v36_sourceCopies _v89_row))) : Prop)) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v91_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v91_tailIndex))) (fun
    (_v92_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v92_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun
    (_v93_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v93_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v94_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v94_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v95_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v95_tailIndex)))
    (PSigma.fst _v83_laterIndex))) (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v96_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v96_tailIndex))) (fun
    (_v97_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v97_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun
    (_v98_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v98_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v99_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v99_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v100_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v100_tailIndex)))
    (PSigma.fst _v83_laterIndex)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v101_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v101_tailIndex))) (fun
    (_v102_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v102_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v103_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v103_tailIndex))) (fun
    (_v104_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v104_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (packedCopies _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun (_v105_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v105_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v106_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v106_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v107_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v107_tailIndex)))
    (PSigma.fst _v83_laterIndex)))) (mixedPackedConvolutions _v1_K _v2_ring _v26_previousTrialBound (fun (_v108_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v108_tailIndex))) (fun (_v109_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v109_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun
    (_v110_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v110_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v111_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v111_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v112_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v112_tailIndex)))
    (PSigma.fst _v83_laterIndex))) (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v113_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v113_tailIndex))) (fun
    (_v114_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v114_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v115_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v115_tailIndex))) (fun
    (_v116_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v116_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun
    (_v117_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v117_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v118_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v118_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v119_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v119_tailIndex)))
    (PSigma.fst _v83_laterIndex))) (mixedPackedConvolutions _v1_K _v2_ring _v26_previousTrialBound (fun (_v120_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v120_tailIndex))) (fun (_v121_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v121_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (packedCopies _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun (_v122_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v122_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v123_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v123_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v124_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v124_tailIndex)))
    (PSigma.fst _v83_laterIndex)))) (mixedPackedConvolutions _v1_K _v2_ring _v26_previousTrialBound (fun (_v125_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v125_tailIndex))) (fun (_v126_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v126_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (packedCopies _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v127_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v127_tailIndex))) (fun
    (_v128_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v128_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun
    (_v129_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v129_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v130_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v130_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v131_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v131_tailIndex)))
    (PSigma.fst _v83_laterIndex))) (mixedPackedConvolutions _v1_K _v2_ring _v26_previousTrialBound (fun (_v132_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v132_tailIndex))) (fun (_v133_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v133_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))) (_v34_previousTrial (fun (_v134_tailIndex
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v134_tailIndex))) (fun (_v135_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v135_tailIndex))) (fun (_v136_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v136_tailIndex))) (PSigma.fst
    _v83_laterIndex) _v88_emptied (fun (_v137_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v26_previousTrialBound)) => (fun (_v138_notSelected : (((_v137_tailRow = (PSigma.fst _v83_laterIndex)) → False) : Prop)) =>
    (_v90_others (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v137_tailRow) (fun
    (_v139_notSelectedFull : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v137_tailRow) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound (PSigma.fst _v83_laterIndex)))) =>
    (_v138_notSelected (rdpc.MatrixMultiplicationExponent.FiniteData.finSucc_injective _v26_previousTrialBound _v137_tailRow
    (PSigma.fst _v83_laterIndex) _v139_notSelectedFull))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (packedCopies _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun (_v140_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v140_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v141_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v141_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v142_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v142_tailIndex)))
    (PSigma.fst _v83_laterIndex))) (mixedPackedConvolutions _v1_K _v2_ring _v26_previousTrialBound (fun (_v143_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v143_tailIndex))) (fun (_v144_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v144_tailIndex))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (packedCopies _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun (_v145_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v145_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v146_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v146_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v147_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v147_tailIndex)))
    (PSigma.fst _v83_laterIndex))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun
    (_v148_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v148_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v149_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v149_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v150_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v150_tailIndex)))
    (PSigma.fst _v83_laterIndex))) (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v151_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v151_tailIndex))) (fun
    (_v152_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v152_tailIndex)))) (mixedPackedConvolutions
    _v1_K _v2_ring _v26_previousTrialBound (fun (_v153_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v26_previousTrialBound)) => (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound
    _v153_tailIndex))) (fun (_v154_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v37_remainingCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v154_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (packedCopies _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun (_v155_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v155_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v156_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v156_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v157_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v157_tailIndex)))
    (PSigma.fst _v83_laterIndex))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun
    (_v158_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v158_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v159_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v159_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v160_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v160_tailIndex)))
    (PSigma.fst _v83_laterIndex))) (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun
    (_v161_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v161_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v162_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v162_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v163_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v163_tailIndex)))
    (PSigma.fst _v83_laterIndex))) (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))) (packedProductSwap _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (packedCopies _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun (_v164_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v164_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v165_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v165_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v166_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v166_tailIndex)))
    (PSigma.fst _v83_laterIndex))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst ((fun (_v167_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v167_tailIndex)))
    (PSigma.fst _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun
    (_v168_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v168_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v169_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v169_tailIndex)))
    (PSigma.fst _v83_laterIndex))) (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((fun (_v170_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v170_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v171_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v171_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v172_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v172_tailIndex)))
    (PSigma.fst _v83_laterIndex))) (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (packedCopies _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst ((fun (_v173_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v173_tailIndex)))
    (PSigma.fst _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun
    (_v174_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v174_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v175_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v175_tailIndex)))
    (PSigma.fst _v83_laterIndex)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)) (fun (_v176_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) _v176_rewriteNatural) (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))) (_v36_sourceCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)) (_v90_others
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound) (fun (_v177_headNotSelected :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound (PSigma.fst _v83_laterIndex)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v26_previousTrialBound (PSigma.fst _v83_laterIndex)
    _v177_headNotSelected))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (mixedPackedConvolutions _v1_K _v2_ring _v26_previousTrialBound (fun (_v178_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v178_tailIndex))) (fun (_v179_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v179_tailIndex)))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    ((fun (_v180_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v180_tailIndex))) (PSigma.fst
    _v83_laterIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((fun (_v181_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v181_tailIndex))) (PSigma.fst
    _v83_laterIndex)))))) ((fun (_v182_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v36_sourceCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v182_tailIndex)))
    (PSigma.fst _v83_laterIndex))) (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v35_recipeRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound)))))) (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v26_previousTrialBound))) (mixedPackedConvolutions _v1_K _v2_ring
    _v26_previousTrialBound (fun (_v183_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) =>
    (_v35_recipeRows (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v183_tailIndex))) (fun
    (_v184_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v26_previousTrialBound)) => (_v37_remainingCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v26_previousTrialBound _v184_tailIndex)))))))) _v38_selectedRow
    (PSigma.snd _v83_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v26_previousTrialBound
    _v38_selectedRow))) _v39_selectedRowEmptied _v41_otherRowsUnchanged))))))))) _v3_length) _v4_recipeRows) _v5_sourceCopies)
    _v6_remainingCopies) _v7_selectedRow) _v8_selectedRowEmptied) _v10_otherRowsUnchanged)

opaque moveMixedCopiesAlongAnActualRowRestriction (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_recipeRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_length)) (_v5_originalCounts :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_length)) (_v6_current
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v7_recipient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v8_rowRestriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_recipeRows
    _v6_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_recipeRows _v6_current)))))
    (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_recipeRows
    _v7_recipient))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_recipeRows
    _v7_recipient))))))) (_v9_movedCounts : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_length)) (_v11_countsAgree : ((∀ (_v10_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), ((_v9_movedCounts _v10_row) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass _v3_length _v6_current
    _v5_originalCounts) _v10_row) ((CopyAllocationArithmetic.pointMass _v3_length _v7_recipient (_v5_originalCounts _v6_current))
    _v10_row)))) : Prop)) : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction
    _v1_K _v2_ring (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_recipeRows _v5_originalCounts) (mixedPackedConvolutions
    _v1_K _v2_ring _v3_length _v4_recipeRows _v9_movedCounts)) :=
  ((fun (_v14_exactMovementCounts : (And (((CopyAllocationArithmetic.eraseMass _v3_length _v6_current _v5_originalCounts)
    _v6_current) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (And ((∀ (_v12_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), (((((_v12_row = _v6_current) → False) : Prop) →
    (((CopyAllocationArithmetic.eraseMass _v3_length _v6_current _v5_originalCounts) _v12_row) = (_v5_originalCounts _v12_row))) :
    Prop)) : Prop) (And ((_v9_movedCounts _v7_recipient) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((CopyAllocationArithmetic.eraseMass _v3_length _v6_current _v5_originalCounts) _v7_recipient) (_v5_originalCounts
    _v6_current))) ((∀ (_v13_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)), (((((_v13_row = _v7_recipient)
    → False) : Prop) → ((_v9_movedCounts _v13_row) = ((CopyAllocationArithmetic.eraseMass _v3_length _v6_current
    _v5_originalCounts) _v13_row))) : Prop)) : Prop))))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_recipeRows _v5_originalCounts)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v4_recipeRows _v7_recipient))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_recipeRows
    _v7_recipient))))) (_v5_originalCounts _v6_current)) (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_recipeRows
    (CopyAllocationArithmetic.eraseMass _v3_length _v6_current _v5_originalCounts))) (mixedPackedConvolutions _v1_K _v2_ring
    _v3_length _v4_recipeRows _v9_movedCounts)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_recipeRows _v5_originalCounts)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v4_recipeRows _v6_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_recipeRows
    _v6_current))))) (_v5_originalCounts _v6_current)) (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_recipeRows
    (CopyAllocationArithmetic.eraseMass _v3_length _v6_current _v5_originalCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring (packedCopies
    _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    (_v4_recipeRows _v7_recipient))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_recipeRows
    _v7_recipient))))) (_v5_originalCounts _v6_current)) (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_recipeRows
    (CopyAllocationArithmetic.eraseMass _v3_length _v6_current _v5_originalCounts))) (extractTheSelectedCopiesFromTheMixedTensor
    _v1_K _v2_ring _v3_length _v4_recipeRows _v5_originalCounts (CopyAllocationArithmetic.eraseMass _v3_length _v6_current
    _v5_originalCounts) _v6_current (And.left _v14_exactMovementCounts) (And.left (And.right _v14_exactMovementCounts)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (PSigma.fst (_v4_recipeRows _v6_current))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd
    (_v4_recipeRows _v6_current))))) (_v5_originalCounts _v6_current)) (packedCopies _v1_K _v2_ring (packedBalancedRow _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_recipeRows _v7_recipient)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_recipeRows _v7_recipient)))))
    (_v5_originalCounts _v6_current)) (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_recipeRows
    (CopyAllocationArithmetic.eraseMass _v3_length _v6_current _v5_originalCounts)) (mixedPackedConvolutions _v1_K _v2_ring
    _v3_length _v4_recipeRows (CopyAllocationArithmetic.eraseMass _v3_length _v6_current _v5_originalCounts))
    (liftTheActualRestrictionThroughCopies _v1_K _v2_ring (packedBalancedRow _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_recipeRows _v6_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_recipeRows _v6_current))))) (packedBalancedRow
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_recipeRows _v7_recipient)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_recipeRows _v7_recipient)))))
    (_v5_originalCounts _v6_current) _v8_rowRestriction)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_recipeRows (CopyAllocationArithmetic.eraseMass _v3_length
    _v6_current _v5_originalCounts))))) (insertCopiesIntoTheReceivingMixedTensorRow _v1_K _v2_ring _v3_length _v4_recipeRows
    (CopyAllocationArithmetic.eraseMass _v3_length _v6_current _v5_originalCounts) _v9_movedCounts _v7_recipient
    (_v5_originalCounts _v6_current) (And.left (And.right (And.right _v14_exactMovementCounts))) (And.right (And.right (And.right
    _v14_exactMovementCounts)))))) (exactCountsForMixedRowMovement _v3_length _v5_originalCounts _v6_current _v7_recipient
    _v9_movedCounts _v11_countsAgree))

theorem predecessorPreservesNaturalOrder (_v1_lower : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_ordered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_lower
    _v2_upper)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v1_lower) (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v2_upper)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v5_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v6_order : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_trialBound _v5_upper)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v4_trialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v5_upper))))) (fun (_v7_upper :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_order : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v7_upper)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v7_upper))))
    (fun (_v9_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_previousTrial : (∀ (_v10_upper
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v11_order : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v9_previousTrialBound _v10_upper)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v9_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v10_upper))))) => (fun (_v13_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v14_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v15_order : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_trialBound)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_trialBound)))) (fun (_v16_impossible : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v16_impossible)))) (fun
    (_v17_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v19_previousTrial : (∀ (_v18_order :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v17_previousTrialBound)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v17_previousTrialBound)))) => (fun (_v20_order :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv _v9_previousTrialBound _v17_previousTrialBound _v20_order))))
    _v13_upper)))) _v1_lower) _v2_upper _v3_ordered)

opaque cropBalancedConvolutionCycle0 (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_sourceFirstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_sourceSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_targetFirstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_targetSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_firstBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_targetFirstPredecessor _v3_sourceFirstPredecessor)) (_v8_secondBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor) (packedBalancedFirstCycle
    _v1_K _v2_ring _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (packedBalancedFirstCycle _v1_K _v2_ring _v5_targetFirstPredecessor _v6_targetSecondPredecessor) (fun (_v9_embeddedCoordinate
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v9_embeddedCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v9_embeddedCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v9_embeddedCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    _v5_targetFirstPredecessor _v3_sourceFirstPredecessor _v7_firstBound)))) (fun (_v10_embeddedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v10_embeddedCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v10_embeddedCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v10_embeddedCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v8_secondBound)))) (fun (_v11_embeddedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v11_embeddedCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    _v11_embeddedCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v11_embeddedCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    _v5_targetFirstPredecessor _v3_sourceFirstPredecessor _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound
    _v8_secondBound))))) (fun (_v12_x : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor))) => (fun (_v13_y :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor))) => (fun (_v14_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) (fun (_v15_replaceCoordinate :
    _v1_K) => (@Eq _v1_K _v15_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) (fun (_v16_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) _v16_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_sourceSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) (fun (_v17_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) _v17_replaceCoordinate))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (fun (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v18_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound)))) (fun (_v19_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_sourceSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x) _v19_rewriteNatural)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound))))) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v12_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v13_y)) _v20_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))))))))

opaque cropBalancedConvolutionCycle1 (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_sourceFirstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_sourceSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_targetFirstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_targetSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_firstBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_targetFirstPredecessor _v3_sourceFirstPredecessor)) (_v8_secondBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor) (packedBalancedSecondCycle
    _v1_K _v2_ring _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (packedBalancedSecondCycle _v1_K _v2_ring _v5_targetFirstPredecessor _v6_targetSecondPredecessor) (fun (_v9_embeddedCoordinate
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v9_embeddedCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v9_embeddedCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v9_embeddedCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v8_secondBound)))) (fun (_v10_embeddedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v10_embeddedCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    _v10_embeddedCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v10_embeddedCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    _v5_targetFirstPredecessor _v3_sourceFirstPredecessor _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound
    _v8_secondBound))))) (fun (_v11_embeddedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v11_embeddedCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v11_embeddedCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v11_embeddedCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    _v5_targetFirstPredecessor _v3_sourceFirstPredecessor _v7_firstBound)))) (fun (_v12_x :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor))) => (fun (_v13_y : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)))) => (fun (_v14_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) (fun (_v15_replaceCoordinate :
    _v1_K) => (@Eq _v1_K _v15_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) (fun (_v16_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) _v16_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_sourceSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) (fun (_v17_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) _v17_replaceCoordinate))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (fun (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v18_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound)))) (fun (_v19_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_sourceSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z) _v19_rewriteNatural)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v12_x))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound))))) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v14_z)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v12_x)) _v20_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))))))))

opaque cropBalancedConvolutionCycle2 (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_sourceFirstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_sourceSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_targetFirstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_targetSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_firstBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_targetFirstPredecessor _v3_sourceFirstPredecessor)) (_v8_secondBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor) (packedBalancedThirdCycle
    _v1_K _v2_ring _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (packedBalancedThirdCycle _v1_K _v2_ring _v5_targetFirstPredecessor _v6_targetSecondPredecessor) (fun (_v9_embeddedCoordinate
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v9_embeddedCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    _v9_embeddedCoordinate)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v9_embeddedCoordinate)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    _v5_targetFirstPredecessor _v3_sourceFirstPredecessor _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound
    _v8_secondBound))))) (fun (_v10_embeddedCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v10_embeddedCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v10_embeddedCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v10_embeddedCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    _v5_targetFirstPredecessor _v3_sourceFirstPredecessor _v7_firstBound)))) (fun (_v11_embeddedCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v11_embeddedCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v11_embeddedCoordinate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v11_embeddedCoordinate) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v8_secondBound)))) (fun (_v12_x :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)))) => (fun (_v13_y :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor))) => (fun (_v14_z : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) (fun (_v15_replaceCoordinate :
    _v1_K) => (@Eq _v1_K _v15_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) (fun (_v16_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) _v16_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_sourceSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) (fun (_v17_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) _v17_replaceCoordinate))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (fun (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v18_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_sourceFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_targetFirstPredecessor) _v13_y) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v5_targetFirstPredecessor
    _v3_sourceFirstPredecessor _v7_firstBound))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound)))) (fun (_v19_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_sourceSecondPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y) _v19_rewriteNatural)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor) _v14_z))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v6_targetSecondPredecessor
    _v4_sourceSecondPredecessor _v8_secondBound)))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound))))) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_targetFirstPredecessor) _v13_y)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v6_targetSecondPredecessor) _v14_z)) _v20_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) _v12_x) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_targetFirstPredecessor _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v5_targetFirstPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor _v7_firstBound _v8_secondBound)))))))))))

opaque restrictBalancedRowToSmallerCoordinates (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_sourceFirstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_sourceSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_targetFirstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_targetSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_firstBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v5_targetFirstPredecessor _v3_sourceFirstPredecessor)) (_v8_secondBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v6_targetSecondPredecessor _v4_sourceSecondPredecessor)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedRow _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor) (packedBalancedRow _v1_K _v2_ring
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor) (packedBalancedSecondCycle
    _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v5_targetFirstPredecessor _v6_targetSecondPredecessor) (packedBalancedSecondCycle
    _v1_K _v2_ring _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_sourceSecondPredecessor _v3_sourceFirstPredecessor) (packedBalancedSecondCycle
    _v1_K _v2_ring _v4_sourceSecondPredecessor _v3_sourceFirstPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring
    _v4_sourceSecondPredecessor _v3_sourceFirstPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v6_targetSecondPredecessor _v5_targetFirstPredecessor) (packedBalancedSecondCycle
    _v1_K _v2_ring _v6_targetSecondPredecessor _v5_targetFirstPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring
    _v6_targetSecondPredecessor _v5_targetFirstPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor) (packedBalancedSecondCycle
    _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v5_targetFirstPredecessor _v6_targetSecondPredecessor) (packedBalancedSecondCycle
    _v1_K _v2_ring _v5_targetFirstPredecessor _v6_targetSecondPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor) (packedBalancedThirdCycle _v1_K _v2_ring _v5_targetFirstPredecessor
    _v6_targetSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor)
    (packedBalancedFirstCycle _v1_K _v2_ring _v5_targetFirstPredecessor _v6_targetSecondPredecessor) (packedBalancedSecondCycle
    _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor) (packedBalancedSecondCycle _v1_K _v2_ring
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor) (cropBalancedConvolutionCycle0 _v1_K _v2_ring
    _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor _v5_targetFirstPredecessor _v6_targetSecondPredecessor _v7_firstBound
    _v8_secondBound) (cropBalancedConvolutionCycle1 _v1_K _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor
    _v5_targetFirstPredecessor _v6_targetSecondPredecessor _v7_firstBound _v8_secondBound)) (cropBalancedConvolutionCycle2 _v1_K
    _v2_ring _v3_sourceFirstPredecessor _v4_sourceSecondPredecessor _v5_targetFirstPredecessor _v6_targetSecondPredecessor
    _v7_firstBound _v8_secondBound))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v4_sourceSecondPredecessor _v3_sourceFirstPredecessor) (packedBalancedSecondCycle
    _v1_K _v2_ring _v4_sourceSecondPredecessor _v3_sourceFirstPredecessor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v6_targetSecondPredecessor _v5_targetFirstPredecessor) (packedBalancedSecondCycle
    _v1_K _v2_ring _v6_targetSecondPredecessor _v5_targetFirstPredecessor)) (packedBalancedThirdCycle _v1_K _v2_ring
    _v4_sourceSecondPredecessor _v3_sourceFirstPredecessor) (packedBalancedThirdCycle _v1_K _v2_ring _v6_targetSecondPredecessor
    _v5_targetFirstPredecessor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v4_sourceSecondPredecessor _v3_sourceFirstPredecessor)
    (packedBalancedFirstCycle _v1_K _v2_ring _v6_targetSecondPredecessor _v5_targetFirstPredecessor) (packedBalancedSecondCycle
    _v1_K _v2_ring _v4_sourceSecondPredecessor _v3_sourceFirstPredecessor) (packedBalancedSecondCycle _v1_K _v2_ring
    _v6_targetSecondPredecessor _v5_targetFirstPredecessor) (cropBalancedConvolutionCycle0 _v1_K _v2_ring
    _v4_sourceSecondPredecessor _v3_sourceFirstPredecessor _v6_targetSecondPredecessor _v5_targetFirstPredecessor _v8_secondBound
    _v7_firstBound) (cropBalancedConvolutionCycle1 _v1_K _v2_ring _v4_sourceSecondPredecessor _v3_sourceFirstPredecessor
    _v6_targetSecondPredecessor _v5_targetFirstPredecessor _v8_secondBound _v7_firstBound)) (cropBalancedConvolutionCycle2 _v1_K
    _v2_ring _v4_sourceSecondPredecessor _v3_sourceFirstPredecessor _v6_targetSecondPredecessor _v5_targetFirstPredecessor
    _v8_secondBound _v7_firstBound)))

opaque crop_prefix_input_restriction (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_length)) (_v5_multiplicities :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_length)) (_v6_current
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v7_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) (_v8_oldPrefix :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_newPrefix : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v10_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_catalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_prefixOrdered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v8_oldPrefix _v9_newPrefix)) (_v13_firstOrdered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (_v4_rows
    _v7_earlier)) (PSigma.fst (_v4_rows _v6_current)))) (_v14_secondOrdered : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (_v4_rows _v7_earlier))) (PSigma.fst (PSigma.snd (_v4_rows _v6_current))))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (mixedPrefixInput _v1_K _v2_ring _v9_newPrefix _v10_diagonalSize _v11_catalystSide (mixedPackedConvolutions _v1_K _v2_ring
    _v3_length _v4_rows _v5_multiplicities)) (mixedPrefixInput _v1_K _v2_ring _v8_oldPrefix _v10_diagonalSize _v11_catalystSide
    (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_rows (CropAllocation.moveRowCopies _v3_length _v6_current _v7_earlier
    _v5_multiplicities)))) :=
  (liftActualRowMovementUnderThePrefixAndCatalyst _v1_K _v2_ring (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_rows
    _v5_multiplicities) (mixedPackedConvolutions _v1_K _v2_ring _v3_length _v4_rows (CropAllocation.moveRowCopies _v3_length
    _v6_current _v7_earlier _v5_multiplicities)) _v8_oldPrefix _v9_newPrefix _v10_diagonalSize _v11_catalystSide
    _v12_prefixOrdered (moveMixedCopiesAlongAnActualRowRestriction _v1_K _v2_ring _v3_length _v4_rows _v5_multiplicities
    _v6_current _v7_earlier (restrictBalancedRowToSmallerCoordinates _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_rows _v6_current)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_rows _v6_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (_v4_rows _v7_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd (_v4_rows _v7_earlier))))
    (predecessorPreservesNaturalOrder (PSigma.fst (_v4_rows _v7_earlier)) (PSigma.fst (_v4_rows _v6_current)) _v13_firstOrdered)
    (predecessorPreservesNaturalOrder (PSigma.fst (PSigma.snd (_v4_rows _v7_earlier))) (PSigma.fst (PSigma.snd (_v4_rows
    _v6_current))) _v14_secondOrdered)) (CropAllocation.moveRowCopies _v3_length _v6_current _v7_earlier _v5_multiplicities) (fun
    (_v15_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_length)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass _v3_length _v6_current
    _v5_multiplicities) _v15_row) ((CopyAllocationArithmetic.pointMass _v3_length _v7_earlier (_v5_multiplicities _v6_current))
    _v15_row)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v16_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((CopyAllocationArithmetic.eraseMass _v3_length _v6_current _v5_multiplicities) _v15_row) ((CopyAllocationArithmetic.pointMass
    _v3_length _v7_earlier (_v5_multiplicities _v6_current)) _v15_row)) (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v15_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v7_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v16_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v15_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v7_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v17_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass _v3_length _v6_current
    _v5_multiplicities) _v15_row) ((CopyAllocationArithmetic.pointMass _v3_length _v7_earlier (_v5_multiplicities _v6_current))
    _v15_row)) (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length
    _v15_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v7_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((CopyAllocationArithmetic.eraseMass _v3_length _v6_current _v5_multiplicities) _v15_row) ((CopyAllocationArithmetic.pointMass
    _v3_length _v7_earlier (_v5_multiplicities _v6_current)) _v15_row)) _v17_rewriteNatural))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (TriplingAllocationArithmetic.natSelector_constant
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v15_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_length _v7_earlier)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((CopyAllocationArithmetic.eraseMass _v3_length _v6_current _v5_multiplicities) _v15_row) ((CopyAllocationArithmetic.pointMass
    _v3_length _v7_earlier (_v5_multiplicities _v6_current)) _v15_row)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass _v3_length _v6_current
    _v5_multiplicities) _v15_row) ((CopyAllocationArithmetic.pointMass _v3_length _v7_earlier (_v5_multiplicities _v6_current))
    _v15_row)))))))

opaque pullbackMixedCatalyticGeometryAtBlock (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type)
    (_v3_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_oldPrefix : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_newPrefix :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_oldSource : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v2_K)) (_v12_newSource : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) (_v13_ordered :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v6_oldPrefix _v7_newPrefix)) (_v14_inputRestriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v2_K _v3_ring
    (mixedPrefixInput _v2_K _v3_ring _v7_newPrefix _v8_diagonalSize _v9_catalystSide _v12_newSource) (mixedPrefixInput _v2_K
    _v3_ring _v6_oldPrefix _v8_diagonalSize _v9_catalystSide _v11_oldSource))) (_v15_geometry : (MixedCatalyticGeometryAtBlock
    _v1_block _v2_K _v3_ring _v4_precision _v5_steps _v6_oldPrefix _v8_diagonalSize _v9_catalystSide _v10_resultSide
    _v11_oldSource)) : (MixedCatalyticGeometryAtBlock _v1_block _v2_K _v3_ring _v4_precision _v5_steps _v7_newPrefix
    _v8_diagonalSize _v9_catalystSide _v10_resultSide _v12_newSource) :=
  (PSigma.mk (PSigma.fst _v15_geometry) (PSigma.mk (PSigma.fst (PSigma.snd _v15_geometry)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.restrictionCompose _v2_K (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v2_K (mixedPrefixInput _v2_K _v3_ring _v7_newPrefix _v8_diagonalSize
    _v9_catalystSide _v12_newSource))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v2_K (mixedPrefixInput _v2_K _v3_ring _v7_newPrefix _v8_diagonalSize
    _v9_catalystSide _v12_newSource))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v2_K (mixedPrefixInput _v2_K _v3_ring _v7_newPrefix _v8_diagonalSize
    _v9_catalystSide _v12_newSource))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v2_K (mixedPrefixInput _v2_K _v3_ring _v6_oldPrefix _v8_diagonalSize
    _v9_catalystSide _v11_oldSource))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v2_K (mixedPrefixInput _v2_K _v3_ring _v6_oldPrefix _v8_diagonalSize
    _v9_catalystSide _v11_oldSource))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v2_K (mixedPrefixInput _v2_K _v3_ring _v6_oldPrefix _v8_diagonalSize
    _v9_catalystSide _v11_oldSource))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v2_K ((PSigma.fst (PSigma.snd _v15_geometry))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v15_geometry)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v2_K ((PSigma.fst
    (PSigma.snd _v15_geometry)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v15_geometry)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v2_K ((PSigma.fst
    (PSigma.snd _v15_geometry)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v15_geometry))))) _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v2_K
    (mixedPrefixInput _v2_K _v3_ring _v7_newPrefix _v8_diagonalSize _v9_catalystSide _v12_newSource)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v2_K
    (mixedPrefixInput _v2_K _v3_ring _v7_newPrefix _v8_diagonalSize _v9_catalystSide _v12_newSource)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v2_K
    (mixedPrefixInput _v2_K _v3_ring _v7_newPrefix _v8_diagonalSize _v9_catalystSide _v12_newSource)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v2_K
    (mixedPrefixInput _v2_K _v3_ring _v6_oldPrefix _v8_diagonalSize _v9_catalystSide _v11_oldSource)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v2_K
    (mixedPrefixInput _v2_K _v3_ring _v6_oldPrefix _v8_diagonalSize _v9_catalystSide _v11_oldSource)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.enumFin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v2_K
    (mixedPrefixInput _v2_K _v3_ring _v6_oldPrefix _v8_diagonalSize _v9_catalystSide _v11_oldSource)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v2_K (mixedPrefixInput _v2_K _v3_ring _v7_newPrefix _v8_diagonalSize
    _v9_catalystSide _v12_newSource)) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v2_K (mixedPrefixInput _v2_K
    _v3_ring _v6_oldPrefix _v8_diagonalSize _v9_catalystSide _v11_oldSource))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v2_K ((PSigma.fst (PSigma.snd _v15_geometry))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v15_geometry)))) _v14_inputRestriction (PSigma.fst
    (PSigma.snd (PSigma.snd _v15_geometry)))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v15_geometry))))
    (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v15_geometry))))) (And.intro (And.left (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v15_geometry)))))) (And.intro (And.left (And.right (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd _v15_geometry))))))) (And.intro (And.left (And.right (And.right (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd _v15_geometry)))))))) (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (PSigma.fst _v15_geometry) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_oldPrefix) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_newPrefix) (And.left (And.right (And.right (And.right (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v15_geometry)))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_oldPrefix _v7_newPrefix
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v13_ordered))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_diagonalSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_catalystSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    _v6_oldPrefix) _v1_block)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    _v7_newPrefix) _v1_block)) (And.right (And.right (And.right (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd _v15_geometry))))))))) (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    _v6_oldPrefix) _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))) _v7_newPrefix) _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    _v6_oldPrefix) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    _v7_newPrefix) _v1_block _v1_block (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    _v6_oldPrefix _v7_newPrefix (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))) _v13_ordered)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_block)))))))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropPayoffArithmetic

theorem poweredCropRatio (_v1_currentNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_currentDenominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_earlierNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_earlierDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_cropRate : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_currentNumerator _v4_earlierDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_earlierNumerator _v2_currentDenominator))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_currentNumerator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_earlierDenominator _v5_exponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_earlierNumerator
    _v5_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_currentDenominator _v5_exponent))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_earlierNumerator _v2_currentDenominator) _v5_exponent) (fun
    (_v7_endpoint2 : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_currentNumerator
    _v5_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_earlierDenominator _v5_exponent)) _v7_endpoint2))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_currentNumerator _v4_earlierDenominator) _v5_exponent) (fun
    (_v8_endpoint1 : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v8_endpoint1 (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_earlierNumerator _v2_currentDenominator) _v5_exponent)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.recurrencePowMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_currentNumerator _v4_earlierDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_earlierNumerator
    _v2_currentDenominator) _v5_exponent _v6_cropRate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v1_currentNumerator _v5_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_earlierDenominator _v5_exponent))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.integerBudgetProductPower _v1_currentNumerator _v4_earlierDenominator
    _v5_exponent)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_earlierNumerator _v5_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_currentDenominator _v5_exponent))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.integerBudgetProductPower _v3_earlierNumerator _v2_currentDenominator
    _v5_exponent))

theorem cropPayoff (_v1_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_movedNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_movedDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_currentNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_currentDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_earlierNumerator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_earlierDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v10_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_earlierNumeratorPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_earlierNumerator)) (_v12_earlierDenominatorPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_earlierDenominator)) (_v13_cropRate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_currentNumerator
    _v9_earlierDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_earlierNumerator _v7_currentDenominator)))
    (_v14_numeratorExchange : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_currentNumerator _v10_exponent)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v8_earlierNumerator _v10_exponent)))) (_v15_denominatorExchange : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_currentDenominator _v10_exponent)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v9_earlierDenominator _v10_exponent)))) (_v16_previousPayoff : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v3_movedNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale _v4_movedDenominator))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale
    _v2_denominator)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.DoublingPath.bernoulli_cancel_positive_right _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale _v2_denominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator
    _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive _v8_earlierNumerator _v10_exponent
    _v11_earlierNumeratorPositive) (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive _v9_earlierDenominator
    _v10_exponent _v12_earlierDenominatorPositive)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_currentDenominator _v10_exponent)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale _v2_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator
    _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_currentNumerator
    _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))) (fun (_v17_endpoint7
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v17_endpoint7
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_currentDenominator _v10_exponent)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono _v3_movedNumerator _v3_movedNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_currentNumerator
    _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator
    _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_currentDenominator _v10_exponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v3_movedNumerator) (poweredCropRatio _v6_currentNumerator
    _v7_currentDenominator _v8_earlierNumerator _v9_earlierDenominator _v10_exponent _v13_cropRate))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v8_earlierNumerator _v10_exponent)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))
    (fun (_v18_endpoint6 : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_currentNumerator
    _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))) _v18_endpoint6))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v6_currentNumerator _v10_exponent)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))
    (fun (_v19_endpoint5 : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_currentNumerator
    _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))) _v19_endpoint5))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v6_currentNumerator _v10_exponent)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))
    (fun (_v20_endpoint3 : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v20_endpoint3 (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v6_currentNumerator _v10_exponent)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator
    _v10_exponent)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_currentNumerator
    _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_movedNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v6_currentNumerator _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_currentNumerator _v10_exponent)) (fun (_v21_endpoint4 :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v6_currentNumerator _v10_exponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v21_endpoint4 (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v9_earlierDenominator _v10_exponent)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent)) _v14_numeratorExchange))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v8_earlierNumerator _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale _v4_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator
    _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_currentDenominator _v10_exponent))) (fun (_v22_endpoint11
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_movedNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_currentDenominator _v10_exponent))) _v22_endpoint11))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono _v3_movedNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale _v4_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator
    _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_currentDenominator _v10_exponent)) _v16_previousPayoff)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale _v2_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator
    _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v8_earlierNumerator _v10_exponent)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))) (fun (_v23_endpoint10 :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale
    _v4_movedDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v8_earlierNumerator _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_currentDenominator _v10_exponent)))
    _v23_endpoint10)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v7_currentDenominator _v10_exponent))) (fun (_v24_endpoint9 : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale _v4_movedDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator
    _v10_exponent) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_currentDenominator _v10_exponent))) _v24_endpoint9))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.integerBudgetProductExchange _v5_scale _v4_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_currentDenominator _v10_exponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v9_earlierDenominator _v10_exponent))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_movedDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v7_currentDenominator _v10_exponent)) (fun (_v25_endpoint8 : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v8_earlierNumerator _v10_exponent)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_movedDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v7_currentDenominator _v10_exponent)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent)) _v25_endpoint8))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v9_earlierDenominator _v10_exponent)) _v15_denominatorExchange)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_scale _v2_denominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent)))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.integerBudgetProductExchange _v5_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v8_earlierNumerator _v10_exponent) _v2_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v9_earlierDenominator _v10_exponent))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropPayoffArithmetic

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropProductArithmetic

theorem product_four_reorder (_v1_a : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_b :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_c : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_d :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d))
    = (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v4_d))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d))) (fun
    (_v5_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v2_b)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d)) _v5_endpoint))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_a _v2_b (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c
    _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v4_d)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v3_c) _v4_d)) (fun (_v6_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d))) _v6_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d)) (fun (_v7_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a
    _v7_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b
    _v3_c) _v4_d) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v3_c) _v4_d) (fun (_v8_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v8_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v3_c) _v4_d))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v4_d))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_b _v3_c _v4_d))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v4_d))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v2_b) _v4_d)) (fun
    (_v9_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v3_c) _v4_d)) _v9_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v3_c) (fun
    (_v10_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v3_c) _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_endpoint _v4_d)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v2_b) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_b
    _v3_c)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v4_d)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v4_d))) (fun (_v11_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v2_b) _v4_d)) _v11_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v2_b) _v4_d) (fun (_v12_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c _v2_b) _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a
    _v12_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_b _v4_d)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_c _v2_b _v4_d))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v4_d)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v4_d)) (fun (_v13_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_endpoint
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a _v3_c)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v4_d)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_a
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_c (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b _v4_d)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_a _v3_c (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_b
    _v4_d)))))))

theorem product_pointwise_mul (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v3_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v2_left _v4_index) (_v3_right _v4_index)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound _v2_left)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound
    _v3_right))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v6_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v5_length)), ((∀ (_v7_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_length)),
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v5_length (fun
    (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_length)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v6_left _v8_index) (_v7_right _v8_index)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v5_length _v6_left)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v5_length
    _v7_right)))) : Prop)) : Prop)) (fun (_v9_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v10_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => rfl)) (fun (_v11_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_induction : ((∀ (_v12_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v11_previous)), ((∀
    (_v13_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v11_previous)), ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    _v11_previous (fun (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v12_left _v14_index) (_v13_right _v14_index)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v11_previous
    _v12_left) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    _v11_previous _v13_right)))) : Prop)) : Prop)) => (fun (_v16_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous))) =>
    (fun (_v17_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previous))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous)) (_v17_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v11_previous (fun
    (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v18_index))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v11_previous (fun
    (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v19_index)))))) (fun (_v20_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v11_previous (fun
    (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul ((fun (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v22_index))) _v21_index)
    ((fun (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v23_index))) _v21_index))))) _v20_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v11_previous (fun
    (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul ((fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v25_index))) _v24_index)
    ((fun (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v26_index))) _v24_index)))) (fun (_v27_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v11_previous (fun
    (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul ((fun (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v11_previous)) => (_v16_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v29_index))) _v28_index)
    ((fun (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v30_index))) _v28_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))) _v27_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v11_previous (fun
    (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v31_index))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v11_previous (fun
    (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v32_index))))) (_v15_induction (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v33_index))) (fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v34_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v11_previous (fun
    (_v35_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v35_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v17_right (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v11_previous)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    _v11_previous (fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v36_index)))))) (product_four_reorder (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous)) (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previous))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v11_previous (fun
    (_v37_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v16_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v37_index))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v11_previous (fun
    (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previous)) => (_v17_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previous _v38_index)))))))))) _v1_bound) _v2_left _v3_right)

theorem weighted_product_add (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v3_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v4_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v5_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_left _v6_index) (_v4_right _v6_index))) _v5_index))))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v7_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v3_left _v7_index)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v8_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_right _v8_index))))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul ((fun (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v10_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v3_left
    _v10_index)))) _v9_index) ((fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v11_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_right _v11_index)))) _v9_index)))) (fun (_v12_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v13_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_left _v14_index) (_v4_right _v14_index)))
    _v13_index))))) _v12_endpoint)) (product_pointwise_equal _v1_bound (fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v2_weights _v15_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_left _v16_index) (_v4_right _v16_index))) _v15_index))))
    (fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul ((fun (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v18_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v3_left
    _v18_index)))) _v17_index) ((fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v19_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_right _v19_index)))) _v17_index))) (fun (_v20_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v20_index) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v3_left
    _v20_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_right
    _v20_index)))) (fun (_v21_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v20_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_left _v20_index) (_v4_right _v20_index)))) _v21_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_left
    _v20_index) (_v4_right _v20_index))) (fun (_v22_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v20_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v3_left _v20_index) (_v4_right _v20_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v20_index) _v22_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v3_left _v20_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_right
    _v20_index))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v3_left
    _v20_index) (_v4_right _v20_index))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v20_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v3_left _v20_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v20_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_right _v20_index))))
    (rdpc.MatrixMultiplicationExponent.ProgramConstruction.integerPowerAdd (_v2_weights _v20_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v3_left
    _v20_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_right
    _v20_index)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v23_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v3_left _v23_index)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v24_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_right _v24_index)))))) (product_pointwise_mul _v1_bound (fun
    (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v25_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v3_left _v25_index)))) (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v2_weights _v26_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_right _v26_index))))))

theorem product_singleton (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v4_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_selected) _v3_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = _v3_value)
    :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v5_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_selected : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_length)) => ((∀ (_v7_value :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v5_length (fun
    (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_length)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_length _v8_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v5_length _v6_selected) _v7_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = _v7_value))
    : Prop)) (fun (_v9_previous : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v10_value :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v9_previous (fun
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous
    _v12_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v11_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_value (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    _v9_previous (fun (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous
    _v13_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v14_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v9_previous (fun
    (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous
    _v15_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v14_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v16_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v9_previous (fun
    (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous
    _v17_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_endpoint
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v9_previous (fun
    (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous
    _v18_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) rfl
    _v10_value
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector_equal
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rfl))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v9_previous (fun
    (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous
    _v19_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v20_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_value
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v9_previous (fun
    (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous
    _v21_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_value _v20_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v9_previous (fun
    (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v23_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v9_previous (fun
    (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous
    _v24_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v23_endpoint)) (product_pointwise_equal _v9_previous (fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v9_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous
    _v25_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous
    _v27_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v28_equality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous _v27_index)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v9_previous _v27_index)) _v28_equality)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (product_one_array _v9_previous)))) _v10_value (mul_one _v10_value)))) (fun (_v29_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v30_selected : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v29_previous)) => (fun (_v33_induction : ((∀ (_v31_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v29_previous (fun
    (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v32_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v30_selected) _v31_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =
    _v31_value)) : Prop)) => (fun (_v34_value : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v34_value) (fun
    (_v35_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v30_selected)) _v34_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v29_previous (fun
    (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous
    _v36_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v29_previous _v30_selected)) _v34_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v35_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v29_previous (fun
    (_v37_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous
    _v37_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v29_previous _v30_selected)) _v34_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v38_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v30_selected)) _v34_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v29_previous (fun
    (_v39_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous
    _v39_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v29_previous _v30_selected)) _v34_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v38_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v30_selected)) _v34_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v40_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v30_selected)) _v34_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v29_previous (fun
    (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous
    _v41_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v29_previous _v30_selected)) _v34_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_endpoint
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v29_previous (fun
    (_v42_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous
    _v42_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v29_previous _v30_selected)) _v34_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector_different
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v30_selected)) _v34_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v43_equality : (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous
    _v30_selected)))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v30_selected)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v44_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v44_endpoint
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v30_selected)) _v43_equality)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v34_value) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v29_previous (fun
    (_v45_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous
    _v45_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v29_previous _v30_selected)) _v34_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v46_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v29_previous (fun
    (_v47_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous
    _v47_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v29_previous _v30_selected)) _v34_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v46_endpoint)))
    rfl _v34_value (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v29_previous (fun
    (_v48_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v48_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v30_selected) _v34_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v49_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v29_previous (fun
    (_v50_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous
    _v50_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v29_previous _v30_selected)) _v34_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v49_endpoint)) (product_pointwise_equal _v29_previous (fun
    (_v51_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous
    _v51_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v29_previous _v30_selected)) _v34_value (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v52_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v52_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v30_selected) _v34_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v53_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v29_previous)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector_successors
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v53_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v29_previous _v30_selected) _v34_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v34_value
    (_v33_induction _v34_value)))) _v34_value (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v34_value)))))) _v1_bound
    _v2_selected) _v3_value)

theorem weighted_product_singleton (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v3_selected
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v4_amount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v5_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v6_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected) _v4_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_index))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v7_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v8_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v9_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected) _v4_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_index))))) _v8_endpoint)) (product_pointwise_equal _v1_bound (fun
    (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v11_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v12_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected) _v4_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_index)))) (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v13_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (xmlSumElim% ((fun (_v15_equality : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound
    _v14_index) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount))
    (fun (_v16_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected) _v4_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected) _v4_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v17_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights
    _v14_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected) _v4_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights
    _v14_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v17_endpoint)))) rfl _v4_amount
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector_equal
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected) _v4_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v15_equality))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (fun (_v18_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v14_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) _v18_endpoint)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound) _v14_index (fun (_v19_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v14_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v2_weights _v19_endpoint) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)))) rfl _v3_selected
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v1_bound _v14_index _v3_selected _v15_equality))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v20_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v20_endpoint
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights
    _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector_equal
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v15_equality)))))) ((fun (_v21_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected)) → False) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v22_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights
    _v14_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected) _v4_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v22_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected) _v4_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v23_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights
    _v14_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected) _v4_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights
    _v14_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v23_endpoint)))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected) _v4_amount
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v21_different))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v24_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v24_endpoint
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v21_different)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_bound _v14_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_selected))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount)) (product_singleton _v1_bound _v3_selected
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v2_weights _v3_selected) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_amount))))

theorem moved_weight_product_exchange (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_current :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) (_v4_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v5_weights :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v6_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v6_index))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v5_weights _v2_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v2_current)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v7_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v7_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v3_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v2_current))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v8_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v8_index)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v9_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v10_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v9_index)))))) (fun (_v11_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v12_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v12_index))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v5_weights _v2_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v2_current)))) _v11_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v2_current)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v4_multiplicities _v2_current))) (fun (_v13_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v14_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v14_index))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v5_weights _v2_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v2_current))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v15_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v15_index))))) _v13_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v16_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v17_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_index))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v18_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v19_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v18_index))))) (fun (_v20_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v20_endpoint
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v21_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v22_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v21_index))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v2_current) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v2_current))) (weighted_product_singleton
    _v1_bound _v5_weights _v2_current (_v4_multiplicities _v2_current)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v23_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v23_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v3_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v2_current)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v24_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v25_index) ((fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v26_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v25_index))) _v24_index))))) (fun (_v27_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v28_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v28_index)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v29_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v30_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v29_index)))))) _v27_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v31_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v32_index) ((fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v33_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v32_index))) _v31_index))))) (fun (_v34_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v34_endpoint
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v35_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v35_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v36_index) ((fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v37_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v36_index))) _v35_index))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v38_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v38_index)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v39_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v39_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v40_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v40_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v39_index)))))) (weighted_product_add _v1_bound _v5_weights
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) (fun (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v41_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v42_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v42_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v42_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v3_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v2_current)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v43_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v43_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_multiplicities _v44_index) ((fun (_v45_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v45_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v44_index))) _v43_index))))) (fun (_v46_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v47_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v47_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v48_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v48_index) ((fun (_v49_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v49_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v48_index))) _v47_index))))) _v46_endpoint)) (product_pointwise_equal
    _v1_bound (fun (_v50_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v50_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v51_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v51_index) ((fun (_v52_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v52_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v51_index))) _v50_index)))) (fun (_v53_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v5_weights _v53_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v54_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_multiplicities _v54_index) ((fun (_v55_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v55_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v54_index))) _v53_index)))) (fun (_v56_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v56_index) ((fun (_v57_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v57_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v56_index)) (fun (_v58_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights
    _v56_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v56_index) ((fun (_v59_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v59_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v2_current) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v56_index)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (_v5_weights _v56_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v58_endpoint)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_multiplicities _v56_index) ((fun (_v60_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v60_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v56_index))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies_balance
    _v1_bound _v2_current _v3_earlier _v4_multiplicities _v56_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v61_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v61_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v61_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v3_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v2_current)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v62_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v62_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v62_index)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v63_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v63_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v64_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v64_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v63_index)))))) (fun (_v65_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v66_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v66_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v67_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v4_multiplicities _v67_index) ((fun (_v68_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v68_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v67_index))) _v66_index))))) _v65_endpoint)) (weighted_product_add
    _v1_bound _v5_weights _v4_multiplicities (fun (_v69_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v69_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v70_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v70_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v70_index)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v3_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v2_current)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v71_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v71_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v72_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v72_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v71_index))))) (fun (_v73_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v74_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v74_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v74_index)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v75_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v75_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v76_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v76_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_bound _v3_earlier) (_v4_multiplicities _v2_current)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v75_index)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v77_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v77_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v77_index))))) _v73_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_weights _v3_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v2_current))) (weighted_product_singleton
    _v1_bound _v5_weights _v3_earlier (_v4_multiplicities _v2_current)))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropProductArithmetic

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropPayoffArithmetic

theorem cropSchedulePayoff (_v1_bound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_current :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) (_v3_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_bound)) (_v4_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound)) (_v5_numerators :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_bound))
    (_v6_denominators : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v1_bound)) (_v7_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_earlierNumeratorPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v5_numerators _v3_earlier))) (_v9_earlierDenominatorPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v6_denominators _v3_earlier))) (_v10_cropRate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v5_numerators
    _v2_current) (_v6_denominators _v3_earlier)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v5_numerators _v3_earlier)
    (_v6_denominators _v2_current)))) (_v13_previousPayoff : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_numerators _v11_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v11_index))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_scale (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound
    (fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v6_denominators _v12_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v12_index)))))))) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_numerators _v14_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v4_multiplicities _v14_index))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_scale
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v6_denominators _v15_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v4_multiplicities _v15_index))))))) :=
  (cropPayoff (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound
    (fun (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_numerators _v16_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v4_multiplicities _v16_index)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v6_denominators _v17_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v4_multiplicities _v17_index)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v5_numerators _v18_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v18_index)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct _v1_bound (fun
    (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_bound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (_v6_denominators _v19_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropAllocation.moveRowCopies
    _v1_bound _v2_current _v3_earlier _v4_multiplicities) _v19_index))))) _v7_scale (_v5_numerators _v2_current) (_v6_denominators
    _v2_current) (_v5_numerators _v3_earlier) (_v6_denominators _v3_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v4_multiplicities _v2_current)) _v8_earlierNumeratorPositive
    _v9_earlierDenominatorPositive _v10_cropRate
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropProductArithmetic.moved_weight_product_exchange
    _v1_bound _v2_current _v3_earlier _v4_multiplicities _v5_numerators)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropProductArithmetic.moved_weight_product_exchange
    _v1_bound _v2_current _v3_earlier _v4_multiplicities _v6_denominators) _v13_previousPayoff)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.CropPayoffArithmetic

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

def boundedCatalyticCropStepDataAtOrder (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type) (_v3_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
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
    : Prop))) (_v16_earlier : (∀ (_v11_earlierPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), (∀ (_v12_given :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v11_earlierPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position))), (∀ (_v13_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), (∀
    (_v15_given : (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v13_multiplicities) _v1_block) ((∀ (_v14_supportedRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_earlierPosition)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_supportedRow)) → ((_v13_multiplicities
    _v14_supportedRow) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop))),
    (CatalyticPrefixDataAtBlockAtOrder _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_earlierPosition) _v6_recipe _v13_multiplicities)))))) (_v18_crop : (PSigma (fun (_v17_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v17_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst ((PSigma.fst _v6_recipe) _v17_earlier))
    (PSigma.fst ((PSigma.fst _v6_recipe) _v7_position))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst
    (PSigma.snd ((PSigma.fst _v6_recipe) _v17_earlier))) (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v17_earlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v17_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))))))))))) :
    (CatalyticPrefixDataAtBlockAtOrder _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v6_recipe _v8_multiplicities) :=
  ((fun (_v20_earlierWithEvidence : (PSigma (fun (_v19_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v19_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst ((PSigma.fst _v6_recipe) _v19_earlier))
    (PSigma.fst ((PSigma.fst _v6_recipe) _v7_position))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst
    (PSigma.snd ((PSigma.fst _v6_recipe) _v19_earlier))) (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v19_earlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v19_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))))))))))) => ((fun
    (_v23_predecessorWithEvidence : (PSigma (fun (_v21_predecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_predecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst _v20_earlierWithEvidence)
    _v8_multiplicities)) = (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v8_multiplicities)) ((∀ (_v22_later :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v22_later)) → (((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position
    (PSigma.fst _v20_earlierWithEvidence) _v8_multiplicities) _v22_later) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop))))))) => ((fun (_v30_diagonalSizeWithEvidence :
    (PSigma (fun (_v24_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v25_catalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v26_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v27_geometry : (MixedCatalyticGeometryAtBlock _v1_block
    _v2_K _v3_ring (PSigma.fst _v4_order) _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence)) _v24_diagonalSize
    _v25_catalystSide _v26_resultSide (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) (CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst _v20_earlierWithEvidence)
    _v8_multiplicities)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v28_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v28_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst
    _v20_earlierWithEvidence) _v8_multiplicities) _v28_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v26_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence)))))
    (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v29_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v29_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst
    _v20_earlierWithEvidence) _v8_multiplicities) _v29_position)))))))))))))))) => ((fun (_v36_catalystSideWithEvidence : (PSigma
    (fun (_v31_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v32_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v33_geometry : (MixedCatalyticGeometryAtBlock _v1_block
    _v2_K _v3_ring (PSigma.fst _v4_order) _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence)) (PSigma.fst
    _v30_diagonalSizeWithEvidence) _v31_catalystSide _v32_resultSide (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) (CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst _v20_earlierWithEvidence)
    _v8_multiplicities)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v34_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v34_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst
    _v20_earlierWithEvidence) _v8_multiplicities) _v34_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v32_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence)))))
    (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v35_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v35_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst
    _v20_earlierWithEvidence) _v8_multiplicities) _v35_position)))))))))))))) => ((fun (_v41_resultSideWithEvidence : (PSigma (fun
    (_v37_resultSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v38_geometry :
    (MixedCatalyticGeometryAtBlock _v1_block _v2_K _v3_ring (PSigma.fst _v4_order) _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence)) (PSigma.fst _v30_diagonalSizeWithEvidence) (PSigma.fst
    _v36_catalystSideWithEvidence) _v37_resultSide (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) (CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst _v20_earlierWithEvidence)
    _v8_multiplicities)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v39_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v39_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst
    _v20_earlierWithEvidence) _v8_multiplicities) _v39_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v37_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence)))))
    (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v40_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v40_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst
    _v20_earlierWithEvidence) _v8_multiplicities) _v40_position)))))))))))) => ((fun (_v45_geometryWithEvidence : (PSigma (fun
    (_v42_geometry : (MixedCatalyticGeometryAtBlock _v1_block _v2_K _v3_ring (PSigma.fst _v4_order) _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence)) (PSigma.fst _v30_diagonalSizeWithEvidence) (PSigma.fst
    _v36_catalystSideWithEvidence) (PSigma.fst _v41_resultSideWithEvidence) (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) (CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst _v20_earlierWithEvidence)
    _v8_multiplicities)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v43_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v43_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst
    _v20_earlierWithEvidence) _v8_multiplicities) _v43_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v41_resultSideWithEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v44_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v44_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst
    _v20_earlierWithEvidence) _v8_multiplicities) _v44_position)))))))))) => (PSigma.mk (PSigma.fst _v30_diagonalSizeWithEvidence)
    (PSigma.mk (PSigma.fst _v36_catalystSideWithEvidence) (PSigma.mk (PSigma.fst _v41_resultSideWithEvidence) (PSigma.mk
    (pullbackMixedCatalyticGeometryAtBlock _v1_block _v2_K _v3_ring (PSigma.fst _v4_order) _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) (PSigma.fst _v30_diagonalSizeWithEvidence)
    (PSigma.fst _v36_catalystSideWithEvidence) (PSigma.fst _v41_resultSideWithEvidence) (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) (CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst _v20_earlierWithEvidence)
    _v8_multiplicities)) (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v6_recipe) _v8_multiplicities) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (And.left (And.right (PSigma.snd _v23_predecessorWithEvidence))))
    (crop_prefix_input_restriction _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) _v8_multiplicities _v7_position (PSigma.fst _v20_earlierWithEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) (PSigma.fst _v30_diagonalSizeWithEvidence)
    (PSigma.fst _v36_catalystSideWithEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (And.left (And.right (PSigma.snd _v23_predecessorWithEvidence))))
    (And.left (And.right (PSigma.snd _v20_earlierWithEvidence))) (And.left (And.right (And.right (PSigma.snd
    _v20_earlierWithEvidence))))) (PSigma.fst _v45_geometryWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v46_productPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v47_weightPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v47_weightPosition))))) _v46_productPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v46_productPosition))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v41_resultSideWithEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v48_productPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v49_weightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v49_weightPosition))))) _v48_productPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v48_productPosition))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v41_resultSideWithEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v50_productPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v51_weightPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v51_weightPosition))))) _v50_productPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v50_productPosition)))))) (CropPayoffArithmetic.cropSchedulePayoff
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst _v20_earlierWithEvidence)
    _v8_multiplicities (fun (_v52_weightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v52_weightPosition))))) (fun (_v53_weightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v53_weightPosition))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v41_resultSideWithEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence))))) (And.left
    (And.right (And.right ((And.left (PSigma.snd _v6_recipe)) (PSigma.fst _v20_earlierWithEvidence))))) (And.left (And.right
    (And.right (And.right ((And.left (PSigma.snd _v6_recipe)) (PSigma.fst _v20_earlierWithEvidence)))))) (And.right (And.right
    (And.right (PSigma.snd _v20_earlierWithEvidence)))) (PSigma.snd _v45_geometryWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v41_resultSideWithEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v41_resultSideWithEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v54_productPosition
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v55_weightPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v55_weightPosition))))) _v54_productPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v54_productPosition))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v56_productPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v57_weightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v57_weightPosition))))) _v56_productPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v56_productPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (PSigma.fst _v41_resultSideWithEvidence) (PSigma.fst
    _v41_resultSideWithEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst _v41_resultSideWithEvidence))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v1_block (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    _v1_block)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v23_predecessorWithEvidence)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v23_predecessorWithEvidence)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (And.left (And.right (PSigma.snd _v23_predecessorWithEvidence)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v58_productPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v59_weightPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v59_weightPosition))))) _v58_productPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v58_productPosition))))))))))))) (PSigma.snd _v41_resultSideWithEvidence))) (PSigma.snd
    _v36_catalystSideWithEvidence))) (PSigma.snd _v30_diagonalSizeWithEvidence))) (_v16_earlier (PSigma.fst
    _v23_predecessorWithEvidence) (And.left (And.right (PSigma.snd _v23_predecessorWithEvidence))) (CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst _v20_earlierWithEvidence)
    _v8_multiplicities) (And.intro (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v8_multiplicities) (fun (_v60_moved_total : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v60_moved_total _v1_block)) (And.left _v10_allocation)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst
    _v20_earlierWithEvidence) _v8_multiplicities)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst
    _v20_earlierWithEvidence) _v8_multiplicities)) (fun (_v61_naturals : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v61_naturals (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position (PSigma.fst _v20_earlierWithEvidence)
    _v8_multiplicities)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v8_multiplicities) (And.left (And.right (And.right
    (PSigma.snd _v23_predecessorWithEvidence)))))) (And.right (And.right (And.right (PSigma.snd
    _v23_predecessorWithEvidence)))))))) (CropAllocation.moveRowCopiesPredecessorData _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v8_multiplicities) _v7_position (PSigma.fst _v20_earlierWithEvidence) _v8_multiplicities (And.left (PSigma.snd
    _v20_earlierWithEvidence)) rfl (And.right _v10_allocation)))) _v18_crop)

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
