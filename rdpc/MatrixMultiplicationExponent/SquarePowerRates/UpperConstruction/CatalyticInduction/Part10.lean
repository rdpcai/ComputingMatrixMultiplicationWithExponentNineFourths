import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part9

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

theorem matchingInterpolationDegreesGiveTheExactNaturalSquarePhase (_v1_groupIndex :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_firstIndex : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v3_secondIndex : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_thirdIndex :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_matchingDegrees : ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_firstIndex _v3_secondIndex) = (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v4_thirdIndex))) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex
    _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) _v3_secondIndex)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))))) :=
  (xmlSumElim% ((fun (_v6_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_groupIndex) _v2_firstIndex)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) _v3_secondIndex)) (fun (_v7_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v3_secondIndex)) _v7_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v2_firstIndex (fun (_v8_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v3_secondIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_rewriteNatural _v8_rewriteNatural)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v3_secondIndex)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)) (fun (_v9_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v9_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)))) rfl _v2_firstIndex (theTriplingGapReconstructsItsUpperIndexExactly _v2_firstIndex _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_groupIndex) _v2_firstIndex
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_trialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_trialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_previousTrial :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v11_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound) _v12_previousTrial))) _v1_groupIndex)
    _v6_leftCase)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_secondIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex))) (fun (_v13_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v3_secondIndex)) _v13_rewriteNatural)) (thePhaseBalanceIsGapSquaredWhenTheFirstIndexIsHigher _v1_groupIndex
    _v3_secondIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (triplingGapSubtractsInTheOrderedNaturalRange
    _v2_firstIndex _v1_groupIndex))) (fun (_v14_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_secondIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex))) _v14_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_secondIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)) (fun (_v15_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_secondIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v15_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (triplingGapSubtractsInTheOrderedNaturalRange
    _v2_firstIndex _v1_groupIndex))))) rfl _v4_thirdIndex (thePhaseBalanceCancelsItsCommonNaturalSummand _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_secondIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) _v4_thirdIndex (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)) _v3_secondIndex) (fun (_v16_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_secondIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex))) _v16_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) _v3_secondIndex) (fun (_v17_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v17_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) _v3_secondIndex))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_secondIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_secondIndex)) (fun (_v18_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)) _v3_secondIndex) _v18_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    _v3_secondIndex)) (fun (_v19_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) _v3_secondIndex) _v19_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) _v3_secondIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_secondIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) _v3_secondIndex) (fun (_v20_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    _v3_secondIndex)) _v20_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)) _v3_secondIndex) (fun (_v21_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v21_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)) _v3_secondIndex))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) _v3_secondIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange
    _v2_firstIndex _v1_groupIndex) _v3_secondIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_secondIndex)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) _v1_groupIndex) _v3_secondIndex) (fun
    (_v22_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) _v3_secondIndex) _v22_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) (fun (_v23_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) _v3_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v23_rewriteNatural _v3_secondIndex))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_secondIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex) _v1_groupIndex _v3_secondIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_secondIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_secondIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex))) (fun (_v24_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v24_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_secondIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_secondIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    _v3_secondIndex)) (fun (_v25_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_secondIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex))) _v25_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_secondIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) (fun (_v26_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_secondIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v26_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    _v3_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v3_secondIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_secondIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) _v3_secondIndex) (fun (_v27_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    _v3_secondIndex)) _v27_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)) _v3_secondIndex) (fun (_v28_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v28_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)) _v3_secondIndex))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) _v3_secondIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange
    _v2_firstIndex _v1_groupIndex) _v3_secondIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v3_secondIndex)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) _v1_groupIndex) _v3_secondIndex) (fun
    (_v29_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) _v3_secondIndex) _v29_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) (fun (_v30_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) _v3_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v30_rewriteNatural _v3_secondIndex))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v1_groupIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v3_secondIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex) _v1_groupIndex _v3_secondIndex))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v4_thirdIndex) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_firstIndex _v3_secondIndex) (fun (_v31_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) _v3_secondIndex) _v31_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) (fun (_v32_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)) _v3_secondIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v32_rewriteNatural _v3_secondIndex))) rfl
    _v2_firstIndex (theTriplingGapReconstructsItsUpperIndexExactly _v2_firstIndex _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_groupIndex) _v2_firstIndex
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v33_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v33_trialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v33_trialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v34_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v35_previousTrial :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v34_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v34_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v34_previousTrialBound) _v35_previousTrial))) _v1_groupIndex)
    _v6_leftCase))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v4_thirdIndex) _v5_matchingDegrees))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (fun (_v36_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (triplingGapSubtractsInTheOrderedNaturalRange
    _v2_firstIndex _v1_groupIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v36_rewriteNatural
    _v36_rewriteNatural)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    _v2_firstIndex _v1_groupIndex) (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex)) (fun (_v37_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v37_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex)))) rfl (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v38_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)) _v38_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    (fun (_v39_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) _v39_rewriteNatural))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (theTriplingGapIsZeroBelowItsLowerIndex _v1_groupIndex _v2_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_groupIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_groupIndex) _v2_firstIndex
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v40_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v40_trialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_trialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v41_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v42_previousTrial :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v41_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v41_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v41_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v41_previousTrialBound) _v42_previousTrial))) _v1_groupIndex)
    _v6_leftCase))) (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex
    _v1_groupIndex)))))))))) ((fun (_v43_rightCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_firstIndex
    _v1_groupIndex)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex
    _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)))) (fun (_v44_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v3_secondIndex)) _v44_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex
    _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)))) (fun (_v45_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v45_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_firstIndex _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v3_secondIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex)))) (fun (_v46_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)))) _v46_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (fun (_v47_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_firstIndex _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v47_rewriteNatural _v47_rewriteNatural)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)))))) rfl _v1_groupIndex (theTriplingGapReconstructsItsUpperIndexExactly _v1_groupIndex _v2_firstIndex
    _v43_rightCase)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_firstIndex _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v1_groupIndex) _v3_secondIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)) (fun (_v48_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex
    _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex
    _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) _v48_rewriteNatural)))) rfl _v3_secondIndex (thePhaseBalanceCancelsItsCommonNaturalSummand
    _v2_firstIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex)) _v3_secondIndex (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)) _v4_thirdIndex) (fun (_v49_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))) _v49_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) _v4_thirdIndex) (fun (_v50_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v50_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) _v4_thirdIndex))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex _v4_thirdIndex)) (fun (_v51_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)) _v4_thirdIndex) _v51_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    _v4_thirdIndex)) (fun (_v52_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) _v4_thirdIndex) _v52_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex) _v4_thirdIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex _v4_thirdIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) _v4_thirdIndex) (fun (_v53_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    _v4_thirdIndex)) _v53_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)) _v4_thirdIndex) (fun (_v54_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v54_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)) _v4_thirdIndex))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex) _v4_thirdIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_firstIndex _v4_thirdIndex)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex) _v2_firstIndex) _v4_thirdIndex) (fun
    (_v55_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) _v4_thirdIndex) _v55_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (fun (_v56_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) _v4_thirdIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v56_rewriteNatural _v4_thirdIndex))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex _v4_thirdIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex) _v2_firstIndex _v4_thirdIndex)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))) (fun (_v57_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v57_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex _v4_thirdIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    _v4_thirdIndex)) (fun (_v58_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex))) _v58_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (fun (_v59_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex _v59_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    _v4_thirdIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v4_thirdIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex _v4_thirdIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) _v4_thirdIndex) (fun (_v60_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    _v4_thirdIndex)) _v60_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)) _v4_thirdIndex) (fun (_v61_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v61_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)) _v4_thirdIndex))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex) _v4_thirdIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_firstIndex _v4_thirdIndex)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex) _v2_firstIndex) _v4_thirdIndex) (fun
    (_v62_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) _v4_thirdIndex) _v62_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (fun (_v63_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) _v4_thirdIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v63_rewriteNatural _v4_thirdIndex))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex _v4_thirdIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex) _v2_firstIndex _v4_thirdIndex))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    _v3_secondIndex) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v4_thirdIndex) (fun (_v64_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) _v4_thirdIndex) _v64_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (fun (_v65_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) _v4_thirdIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v65_rewriteNatural _v4_thirdIndex))) rfl
    _v1_groupIndex (theTriplingGapReconstructsItsUpperIndexExactly _v1_groupIndex _v2_firstIndex _v43_rightCase))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex _v3_secondIndex) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    _v3_secondIndex) (fun (_v66_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v66_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_firstIndex _v3_secondIndex))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex _v4_thirdIndex)
    _v5_matchingDegrees))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))) _v4_thirdIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))) (fun (_v67_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_firstIndex
    _v2_firstIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_thirdIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)))) _v67_rewriteNatural)) (thePhaseBalanceIsGapSquaredWhenTheGroupIndexIsHigher _v2_firstIndex _v4_thirdIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex _v1_groupIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_groupIndex
    _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex))) (fun (_v68_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))) _v4_thirdIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))) _v68_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)) (fun (_v69_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstIndex
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))) _v4_thirdIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v69_rewriteNatural _v69_rewriteNatural)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v69_rewriteNatural
    _v69_rewriteNatural) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex))))) rfl _v1_groupIndex (theTriplingGapReconstructsItsUpperIndexExactly _v1_groupIndex
    _v2_firstIndex _v43_rightCase)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    (fun (_v70_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_groupIndex
    _v1_groupIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_groupIndex _v1_groupIndex) _v4_thirdIndex)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v70_rewriteNatural
    _v70_rewriteNatural)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    _v2_firstIndex _v1_groupIndex) (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex)) (fun (_v71_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v71_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex)))) rfl (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)) (fun (_v72_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex)) _v72_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex) (fun (_v73_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v2_firstIndex _v1_groupIndex)
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v73_rewriteNatural (triplingGapSubtractsInTheOrderedNaturalRange
    _v1_groupIndex _v2_firstIndex)))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (theTriplingGapIsZeroBelowItsLowerIndex _v2_firstIndex _v1_groupIndex _v43_rightCase))
    (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex _v2_firstIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (triplingGapSubtractsInTheOrderedNaturalRange _v1_groupIndex
    _v2_firstIndex)))))))))) ((triplingNaturalCutIsAnExecutableDecision _v1_groupIndex _v2_firstIndex)))

theorem aNewtonDenominatorSplitsIntoItsActualPrefixAndSuffix (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_offset :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_prefixLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_suffixLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v6_suffixLength)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset _v5_prefixLength) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset _v5_prefixLength) _v6_suffixLength))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v7_trialBound)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset _v5_prefixLength) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset _v5_prefixLength) _v7_trialBound)))) (@Eq.ndrec _v1_K
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset _v5_prefixLength) (fun (_v8_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v8_replaceCoordinate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    _v4_offset _v9_rewriteNatural))) rfl _v5_prefixLength (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    _v5_prefixLength)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter _v4_offset _v5_prefixLength) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter _v4_offset _v5_prefixLength) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun
    (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K _v10_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset _v5_prefixLength)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))) rfl (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset _v5_prefixLength) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset _v5_prefixLength)))) (fun (_v11_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v12_previousTrial : ((triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v11_previousTrialBound))
    = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset _v5_prefixLength) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset _v5_prefixLength) _v11_previousTrialBound)))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset _v5_prefixLength) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    _v5_prefixLength) _v11_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v11_previousTrialBound)))))))) (fun
    (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousTrialBound))) _v13_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter _v4_offset _v5_prefixLength) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset _v5_prefixLength) _v11_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v11_previousTrialBound))))))) (fun (_v14_replaceCoordinate
    : _v1_K) => (@Eq _v1_K (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousTrialBound))) _v14_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v11_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v11_previousTrialBound))))))) (fun (_v15_replaceCoordinate
    : _v1_K) => (@Eq _v1_K (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousTrialBound))) _v15_replaceCoordinate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousTrialBound)) (fun (_v16_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_prefixLength (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound)))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset _v16_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength
    _v11_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v5_prefixLength _v11_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset _v5_prefixLength)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    _v5_prefixLength) _v11_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v11_previousTrialBound))))))) (@Eq.ndrec _v1_K
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_prefixLength _v11_previousTrialBound)) (fun (_v17_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v11_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v11_previousTrialBound)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v17_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v11_previousTrialBound))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset _v5_prefixLength) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset _v5_prefixLength) _v11_previousTrialBound)) _v12_previousTrial))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset _v5_prefixLength) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    _v5_prefixLength) _v11_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v11_previousTrialBound))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset _v5_prefixLength) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset _v5_prefixLength) _v11_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v11_previousTrialBound))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset _v5_prefixLength) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset _v5_prefixLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength
    _v11_previousTrialBound))) (fun (_v18_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset _v5_prefixLength) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    _v5_prefixLength) _v11_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength _v11_previousTrialBound))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset _v5_prefixLength) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    _v5_prefixLength) _v11_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v18_rewriteNatural)))))))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    _v5_prefixLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousTrialBound))) (fun (_v19_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength
    _v11_previousTrialBound))) _v19_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength
    _v11_previousTrialBound)) (fun (_v20_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength
    _v11_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset _v20_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousTrialBound)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v11_previousTrialBound)) (fun (_v21_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v21_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_prefixLength (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_prefixLength
    _v11_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v5_prefixLength _v11_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    _v5_prefixLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset _v5_prefixLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound)) (fun (_v22_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    _v5_prefixLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_prefixLength (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc _v4_offset _v5_prefixLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound)))))))) _v6_suffixLength)

def triplingNewtonBasisAtAScalarPoint (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_unitParameter : _v1_K) (_v4_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_point : _v1_K) : _v1_K :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (fun (_v7_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_previousTrial : _v1_K)
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v8_previousTrial
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v5_point
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v7_previousTrialBound)))))) _v4_basisOrder)

theorem aNewtonBasisPolynomialVanishesAtEarlierNodes (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_unitParameter : _v1_K) (_v4_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_node : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_node)
    _v4_basisOrder)) : ((triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter _v4_basisOrder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v5_node)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v8_node : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v9_strict : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_node) _v7_trialBound)), ((triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter _v7_trialBound
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v8_node)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))) (fun (_v10_node :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_strict : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_node) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (@False.elim ((triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter _v10_node)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero _v10_node
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_node)
    _v11_strict))))) (fun (_v12_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previousTrial
    : (∀ (_v13_node : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v14_strict :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_node)
    _v12_previousTrialBound)), ((triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter _v12_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v13_node)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))))) => (fun (_v16_node :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v17_strict : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_node) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v12_previousTrialBound))) => (Or.elim (rdpc.MatrixMultiplicationExponent.FiniteData.natCompareLT _v16_node
    _v12_previousTrialBound) (fun (_v18_lowerNode : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_node) _v12_previousTrialBound)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v12_previousTrialBound)))) (fun (_v19_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_unitParameter _v12_previousTrialBound (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter _v16_node)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v12_previousTrialBound)))) _v19_replaceCoordinate)) (@Eq.ndrec _v1_K
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter _v12_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node)) (fun (_v20_replaceCoordinate
    : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint
    _v1_K _v2_ring _v3_unitParameter _v12_previousTrialBound (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter _v16_node)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v12_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v20_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v12_previousTrialBound)))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (_v15_previousTrial _v16_node _v18_lowerNode)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v12_previousTrialBound)))))) (fun (_v21_sameNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v12_previousTrialBound _v16_node)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_unitParameter _v12_previousTrialBound (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter _v16_node)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun
    (_v22_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter _v12_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v16_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v12_previousTrialBound))))
    _v22_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v12_previousTrialBound))) (fun (_v23_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_unitParameter _v12_previousTrialBound (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter _v16_node)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v12_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter _v12_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node)) _v23_replaceCoordinate)))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v12_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v12_previousTrialBound))) (fun
    (_v24_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v12_previousTrialBound))) _v24_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node) (fun (_v25_replaceCoordinate
    : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v16_node)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v12_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    _v25_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v12_previousTrialBound))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v12_previousTrialBound) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_node (fun (_v26_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v16_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    _v26_rewriteNatural))) rfl _v12_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_antisymm _v16_node
    _v12_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv _v16_node _v12_previousTrialBound
    _v17_strict) _v21_sameNode))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_unitParameter _v12_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_unitParameter _v12_previousTrialBound (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter _v16_node)))))))))) _v4_basisOrder) _v5_node _v6_earlier)

theorem splittingTheFirstNewtonDifferenceKeepsTheRemainingFactors (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_offset :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_order : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_order)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)))) (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) _v5_order))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_trialBound)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)))) (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) _v6_trialBound)))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)))) (fun (_v7_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v7_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset))))) (fun (_v8_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v8_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v9_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v9_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v10_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v10_rewriteNatural))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v11_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v4_offset rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v12_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_rewriteNatural))) rfl _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v4_offset))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v13_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset))))))) (fun (_v14_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previousTrial : ((triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)))) (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) _v14_previousTrialBound)))) =>
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))))))) (fun (_v16_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))))) _v16_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)))) (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))))) (fun (_v17_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))))) _v17_replaceCoordinate)) (@Eq.ndrec
    _v1_K (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (fun (_v18_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)))) (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) _v14_previousTrialBound))
    _v15_previousTrial) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)))) (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound))) (fun (_v19_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v19_rewriteNatural))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound))) (fun (_v20_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound))) _v20_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (fun (_v21_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v21_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_offset) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v4_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))))))) _v5_order)

theorem theTwoNewtonTermsMergeWithoutDividing (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_offsetPower : _v1_K) (_v4_orderPower : _v1_K) (_v5_commonProduct : _v1_K) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v4_orderPower)) _v5_commonProduct) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v4_orderPower (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)) _v5_commonProduct))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower _v3_offsetPower))) _v5_commonProduct)) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)))) _v5_commonProduct) (fun
    (_v6_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower)) _v5_commonProduct)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)) _v5_commonProduct)))
    _v6_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower)) _v5_commonProduct)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v3_offsetPower))) _v5_commonProduct)) (fun (_v7_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v4_orderPower)) _v5_commonProduct) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v4_orderPower (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)) _v5_commonProduct)))
    _v7_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)) _v5_commonProduct)) (fun
    (_v8_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower)) _v5_commonProduct)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)) _v5_commonProduct)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v4_orderPower)) _v5_commonProduct) _v8_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v3_offsetPower))) _v5_commonProduct) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower))) _v5_commonProduct) (fun
    (_v9_replaceCoordinate : _v1_K) => (@Eq _v1_K _v9_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower))) _v5_commonProduct))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)) _v5_commonProduct))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)) _v5_commonProduct)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v4_orderPower)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)))) _v5_commonProduct)
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)))) _v5_commonProduct) (fun
    (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K _v10_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)))) _v5_commonProduct))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v4_orderPower)) _v5_commonProduct) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower))) _v5_commonProduct))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.right_distrib _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower))) _v5_commonProduct)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower _v3_offsetPower))) _v5_commonProduct) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)))) (fun (_v11_replaceCoordinate
    : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)))) _v5_commonProduct)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v11_replaceCoordinate _v5_commonProduct))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower _v3_offsetPower))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower _v3_offsetPower))))) (fun (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)))) _v12_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower _v3_offsetPower)))) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)))) _v13_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower))) (fun (_v14_replaceCoordinate
    : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower)) _v14_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower _v3_offsetPower))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring _v4_orderPower (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower))) (fun (_v15_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower))) _v15_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v4_orderPower (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower))) (fun
    (_v16_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v4_orderPower (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v3_offsetPower))) _v16_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.left_distrib _v1_K
    _v2_ring _v4_orderPower (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v17_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v17_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower))))) rfl _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_K _v2_ring _v4_orderPower)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower _v3_offsetPower))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)) (fun
    (_v18_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    _v4_orderPower (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_offsetPower)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v4_orderPower _v18_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower _v3_offsetPower)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_neg _v1_K _v2_ring
    _v4_orderPower _v3_offsetPower)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower _v3_offsetPower))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_assoc _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v4_orderPower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower _v3_offsetPower))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower _v3_offsetPower)))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower _v3_offsetPower)))) (fun (_v19_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_orderPower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v4_orderPower
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower _v3_offsetPower))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v19_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v4_orderPower _v3_offsetPower)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_add_cancel _v1_K _v2_ring
    _v4_orderPower (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_orderPower _v3_offsetPower)))))))

def triplingNewtonGaussianEntry (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_parameter : _v1_K) (_v4_offset : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_order :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : _v1_K :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_remainingWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), _v1_K)) (fun (_v8_remainingWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (fun (_v9_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_previousTrial : (∀
    (_v10_remainingWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), _v1_K)) => (fun (_v12_remainingWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun
    (_v13_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v1_K)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (fun (_v14_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previousTrial : _v1_K) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v15_previousTrial
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (_v11_previousTrial
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))))) _v12_remainingWidth)))) _v4_offset)
    _v5_order)

theorem newtonValuesHaveTheExactDivisionFreeGaussianFactors (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_offset :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_order : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_order) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v4_offset _v5_order)) = (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v4_offset _v5_order)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_order : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v7_order) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v6_trialBound _v7_order)) = (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v6_trialBound
    _v7_order)))) (fun (_v8_order : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v8_order))) (fun (_v9_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_previousTrial : (∀ (_v10_order :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v10_order) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter _v9_previousTrialBound _v10_order)) =
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v9_previousTrialBound _v10_order)))) => (fun (_v12_order :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun
    (_v13_trialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_trialBound) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v13_trialBound)) =
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v13_trialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v14_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previousTrial :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound) (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) = (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_previousTrialBound))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) (fun (_v16_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) _v16_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) (fun (_v17_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) _v17_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound)))) (fun (_v18_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) _v18_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))) (fun (_v19_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) _v19_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))) (fun
    (_v20_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) _v20_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.left_distrib _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_previousTrialBound)) (fun
    (_v21_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v21_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound) (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound))) (fun (_v22_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_previousTrialBound))
    _v22_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))) (triplingNewtonGaussianEntry _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) (fun (_v23_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_previousTrialBound))
    _v23_replaceCoordinate)) (@Eq.ndrec _v1_K (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (fun (_v24_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v24_replaceCoordinate (triplingNewtonGaussianEntry _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v14_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))) (fun (_v25_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound) _v25_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (fun (_v26_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v26_rewriteNatural))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound) (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_previousTrialBound)) (fun
    (_v27_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))) (triplingNewtonGaussianEntry _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) _v27_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v14_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))) (fun (_v28_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))) (triplingNewtonGaussianEntry _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v28_replaceCoordinate
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound) (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound)
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v14_previousTrialBound) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound) _v14_previousTrialBound)) (fun
    (_v29_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v14_previousTrialBound) (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) _v29_replaceCoordinate))) rfl
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound) _v15_previousTrial)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound)))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) (fun
    (_v30_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) _v30_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound))) (fun (_v31_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    _v31_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) (fun (_v32_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    _v32_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (fun
    (_v33_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) _v33_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (fun
    (_v34_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))) _v34_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (fun
    (_v35_replaceCoordinate : _v1_K) => (@Eq _v1_K _v35_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (fun (_v36_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v36_replaceCoordinate (triplingNewtonGaussianEntry _v1_K
    _v2_ring _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (fun (_v37_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    _v37_replaceCoordinate))) rfl (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v9_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (_v11_previousTrial
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound))) (@Eq.ndrec _v1_K (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (fun
    (_v38_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter _v9_previousTrialBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) _v38_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound)) (splittingTheFirstNewtonDifferenceKeepsTheRemainingFactors _v1_K _v2_ring
    _v3_parameter _v9_previousTrialBound _v14_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) (theTwoNewtonTermsMergeWithoutDividing _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) (fun (_v39_replaceCoordinate : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v39_replaceCoordinate))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) _v14_previousTrialBound)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) (fun
    (_v40_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) _v40_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))) (fun
    (_v41_replaceCoordinate : _v1_K) => (@Eq _v1_K _v41_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_add _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)) (fun (_v42_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v42_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound))))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v9_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_previousTrialBound)
    _v14_previousTrialBound))))) _v12_order)))) _v4_offset) _v5_order)

theorem aNewtonNodeDifferenceFactorsWithoutDivision (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_basePower : _v1_K) (_v4_offsetPower : _v1_K) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v3_basePower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v4_offsetPower))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_basePower _v4_offsetPower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_basePower))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_basePower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_basePower _v4_offsetPower)) (fun
    (_v5_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_basePower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_offsetPower))) _v5_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_basePower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring _v3_basePower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_offsetPower))) (fun
    (_v6_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_basePower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_offsetPower))) _v6_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring _v3_basePower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring _v3_basePower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_offsetPower))) (fun
    (_v7_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_basePower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_offsetPower))) _v7_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.left_distrib _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_basePower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v4_offsetPower)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_basePower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring _v3_basePower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_offsetPower))) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v3_basePower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun
    (_v8_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring _v3_basePower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring _v3_basePower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_offsetPower)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v8_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring _v3_basePower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_offsetPower))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_basePower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v3_basePower)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_basePower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_basePower _v4_offsetPower)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring _v3_basePower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_offsetPower)) (fun
    (_v9_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_basePower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring _v3_basePower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v4_offsetPower)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring _v3_basePower) _v9_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v3_basePower _v4_offsetPower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_mul_neg _v1_K _v2_ring _v3_basePower
    _v4_offsetPower))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_basePower _v4_offsetPower)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v3_basePower))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_comm _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring _v3_basePower) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_basePower
    _v4_offsetPower)))

theorem theNewtonNodeValueHasItsExplicitSignedMonomialAndDifferences (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_unitParameter : _v1_K) (_v4_basisOrder :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_offset : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter _v4_basisOrder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_offset _v4_basisOrder))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_unitParameter _v4_basisOrder) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter _v5_offset
    _v4_basisOrder))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_offset : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    ((triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter _v6_trialBound
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_offset _v6_trialBound))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_unitParameter _v6_trialBound) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter _v7_offset
    _v6_trialBound))))) (fun (_v8_offset : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (fun (_v9_replaceCoordinate : _v1_K) => (@Eq
    _v1_K _v9_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)))) (fun (_v10_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v12_previousTrial : (∀ (_v11_offset : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((triplingNewtonBasisAtAScalarPoint
    _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_offset _v10_previousTrialBound))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_unitParameter _v10_previousTrialBound) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter _v11_offset
    _v10_previousTrialBound))))) => (fun (_v13_offset : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)))) (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound))) (fun
    (_v14_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound))))
    _v14_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_unitParameter _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)))))) (fun (_v15_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_unitParameter _v10_previousTrialBound (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound)))) _v15_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_offset) _v10_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)))))) (fun (_v16_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_unitParameter _v10_previousTrialBound (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound)))) _v16_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_offset) _v10_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)))) (fun
    (_v17_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound))))
    _v17_replaceCoordinate)) (@Eq.ndrec _v1_K (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter
    _v10_previousTrialBound (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)))) (fun (_v18_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_unitParameter _v10_previousTrialBound (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v18_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_unitParameter _v10_previousTrialBound) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound)) (@Eq.ndrec _v1_K
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)
    _v10_previousTrialBound))) (fun (_v19_replaceCoordinate : _v1_K) => (@Eq _v1_K (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))) _v19_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound))) (fun (_v20_replaceCoordinate : _v1_K) => (@Eq _v1_K (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))) (triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound _v20_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)
    _v10_previousTrialBound)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)) (fun (_v21_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    _v21_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset _v10_previousTrialBound)) (fun (_v22_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)) _v22_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v13_offset
    _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound) (fun (_v23_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v23_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)
    _v10_previousTrialBound))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset _v10_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v13_offset _v10_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_unitParameter _v10_previousTrialBound) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound)) (_v12_previousTrial
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial
    _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound))) (fun (_v24_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_offset) _v10_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_offset) _v10_previousTrialBound)) _v24_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    _v10_previousTrialBound))) (fun (_v25_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound))) _v25_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound))) (fun (_v26_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    _v26_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))) (fun (_v27_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound))) _v27_replaceCoordinate)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)) (fun (_v28_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    _v28_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound) (fun (_v29_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v10_previousTrialBound)) _v29_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    _v10_previousTrialBound)) (fun (_v30_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)) _v30_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ _v13_offset _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)
    _v10_previousTrialBound) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)
    _v10_previousTrialBound) (fun (_v31_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v31_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_offset
    _v10_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v13_offset _v10_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_add _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))))) (fun (_v32_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v32_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    _v10_previousTrialBound))) (aNewtonNodeDifferenceFactorsWithoutDivision _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial
    _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)))))) (exchangeTheMiddleScalarFactorsOfTwoProducts _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_offset) _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial
    _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_offset) _v10_previousTrialBound))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_offset) _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))))) (fun (_v33_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter _v10_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_offset) _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial
    _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)))
    _v33_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)))) (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_unitParameter _v13_offset (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset)))) (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset) _v10_previousTrialBound)) (fun
    (_v34_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_unitParameter _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_offset) _v10_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_unitParameter _v10_previousTrialBound) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_unitParameter _v10_previousTrialBound)))
    _v34_replaceCoordinate))) rfl (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)) (@Eq.ndrec _v1_K
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)) (fun (_v35_replaceCoordinate : _v1_K) => (@Eq
    _v1_K _v35_replaceCoordinate (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter _v13_offset
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_previousTrialBound)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_offset))))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_unitParameter (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_offset) _v10_previousTrialBound)) (splittingTheFirstNewtonDifferenceKeepsTheRemainingFactors _v1_K _v2_ring
    _v3_unitParameter _v13_offset _v10_previousTrialBound))))))) _v4_basisOrder) _v5_offset)

theorem actualNewtonEvaluationFactorsThroughTheUnitTriangularMatrix (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_node :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_basisOrder : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v5_basisOrder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_node)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim% ((fun (_v6_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_node)
    _v5_basisOrder)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v7_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_basisOrder _v4_node)) => (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder)))
    ((triplingNaturalCutIsAnExecutableDecision _v4_node _v5_basisOrder))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter _v5_basisOrder)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v5_basisOrder)))) :=
  (xmlSumRec% ((fun (_v22_sectorDecision : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_node) _v5_basisOrder))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_basisOrder _v4_node)))) => ((triplingNewtonBasisAtAScalarPoint _v1_K
    _v2_ring _v3_parameter _v5_basisOrder (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    _v4_node)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (xmlSumElim% ((fun (_v23_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_node)
    _v5_basisOrder)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v24_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_basisOrder _v4_node)) => (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder))) (_v22_sectorDecision))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter _v5_basisOrder) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_basisOrder)))))) ((triplingNaturalCutIsAnExecutableDecision _v4_node
    _v5_basisOrder)) ((fun (_v8_insideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_node) _v5_basisOrder)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v9_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v5_basisOrder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_node)) _v9_replaceCoordinate))
    (aNewtonBasisPolynomialVanishesAtEarlierNodes _v1_K _v2_ring _v3_parameter _v5_basisOrder _v4_node _v8_insideSector)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial
    _v1_K _v2_ring _v3_parameter _v5_basisOrder) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_basisOrder))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial
    _v1_K _v2_ring _v3_parameter _v5_basisOrder) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_basisOrder))) (fun (_v10_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v10_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter _v5_basisOrder)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v5_basisOrder))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter _v5_basisOrder)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v5_basisOrder))))))) ((fun (_v11_outsideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_basisOrder
    _v4_node)) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter _v5_basisOrder) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_basisOrder)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder)) (fun
    (_v12_replaceCoordinate : _v1_K) => (@Eq _v1_K (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v5_basisOrder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_node)) _v12_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial
    _v1_K _v2_ring _v3_parameter _v5_basisOrder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v5_basisOrder) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_node _v5_basisOrder) _v5_basisOrder))) (fun (_v13_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v5_basisOrder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_node)) _v13_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial
    _v1_K _v2_ring _v3_parameter _v5_basisOrder) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder)) (fun (_v14_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v5_basisOrder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_node)) _v14_replaceCoordinate))
    (@Eq.ndrec _v1_K (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v5_basisOrder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder)
    _v5_basisOrder))) (fun (_v15_replaceCoordinate : _v1_K) => (@Eq _v1_K (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_parameter _v5_basisOrder (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_node))
    _v15_replaceCoordinate)) (@Eq.ndrec _v1_K (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v5_basisOrder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder)
    _v5_basisOrder))) (fun (_v16_replaceCoordinate : _v1_K) => (@Eq _v1_K _v16_replaceCoordinate
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v5_basisOrder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder)
    _v5_basisOrder))))) rfl (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v5_basisOrder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v4_node)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring
    _v3_parameter _v5_basisOrder (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder)
    _v5_basisOrder))) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter _v5_basisOrder
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter _v17_rewriteNatural)))) rfl _v4_node
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_basisOrder
    (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder)) (fun (_v18_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder)
    _v5_basisOrder) _v18_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder) _v4_node
    (theTriplingGapReconstructsItsUpperIndexExactly _v4_node _v5_basisOrder _v11_outsideSector))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter _v5_basisOrder) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder))
    (theNewtonNodeValueHasItsExplicitSignedMonomialAndDifferences _v1_K _v2_ring _v3_parameter _v5_basisOrder
    (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter _v5_basisOrder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_basisOrder) (triplingNewtonGaussianEntry _v1_K
    _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder))) (@Eq.ndrec
    _v1_K (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_node
    _v5_basisOrder) _v5_basisOrder) (fun (_v19_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter _v5_basisOrder) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter _v5_basisOrder) _v19_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v5_basisOrder) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_node _v5_basisOrder) _v5_basisOrder)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v5_basisOrder) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_node _v5_basisOrder) _v5_basisOrder)) (fun (_v20_replaceCoordinate : _v1_K) => (@Eq _v1_K _v20_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_basisOrder) (triplingNewtonGaussianEntry _v1_K
    _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder)))) rfl
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_node
    _v5_basisOrder) _v5_basisOrder) (newtonValuesHaveTheExactDivisionFreeGaussianFactors _v1_K _v2_ring _v3_parameter
    (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter _v5_basisOrder)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v5_basisOrder)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_node _v5_basisOrder) _v5_basisOrder)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter _v5_basisOrder) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_basisOrder)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder)) (fun
    (_v21_replaceCoordinate : _v1_K) => (@Eq _v1_K _v21_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial
    _v1_K _v2_ring _v3_parameter _v5_basisOrder) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_basisOrder)) (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter _v5_basisOrder) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v5_basisOrder) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_node _v5_basisOrder) _v5_basisOrder))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter _v5_basisOrder) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_basisOrder) (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter
    (triplingGapSubtractsInTheOrderedNaturalRange _v4_node _v5_basisOrder) _v5_basisOrder)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter _v5_basisOrder) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_basisOrder)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter _v5_basisOrder)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v5_basisOrder)) (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_node _v5_basisOrder) _v5_basisOrder))))))

theorem forwardSubstitutionUndoesTheActualNewtonEvaluationMatrix (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_size :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_matrix : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v3_size) _v3_size)) (_v5_unknowns :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v3_size)) (_v7_diagonal : ((∀ (_v6_diagonal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)), ((_v4_matrix _v6_diagonal _v6_diagonal) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) : Prop)) (_v10_upperFaces : ((∀ (_v8_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)), ((∀ (_v9_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_size
    _v8_row)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v3_size _v9_column)) → ((_v4_matrix _v8_row _v9_column) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) : Prop)) : Prop)) : Prop)) : ((∀ (_v11_solvedRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v3_size (fun (_v12_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v3_size
    _v4_matrix _v11_solvedRow _v12_column) ((fun (_v13_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v3_size (fun (_v14_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_size)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v4_matrix _v13_row _v14_column) (_v5_unknowns _v14_column))))) _v12_column)))) = (_v5_unknowns _v11_solvedRow))) :
    Prop) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v15_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v16_matrix : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v15_trialBound) _v15_trialBound)), (∀ (_v17_unknowns :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v15_trialBound)), (∀ (_v19_diagonal : ((∀ (_v18_diagonal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_trialBound)), ((_v16_matrix _v18_diagonal _v18_diagonal) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) : Prop)), (∀ (_v22_upperFaces : ((∀ (_v20_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_trialBound)), ((∀ (_v21_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_trialBound)), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v15_trialBound
    _v20_row)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v15_trialBound _v21_column)) → ((_v16_matrix _v20_row
    _v21_column) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) : Prop)) : Prop)) : Prop)), ((∀
    (_v23_solvedRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_trialBound)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v15_trialBound (fun (_v24_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_trialBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v15_trialBound _v16_matrix _v23_solvedRow _v24_column) ((fun
    (_v25_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_trialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v15_trialBound (fun (_v26_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_trialBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v16_matrix _v25_row _v26_column) (_v17_unknowns _v26_column))))) _v24_column)))) = (_v17_unknowns
    _v23_solvedRow))) : Prop)))))) (fun (_v27_matrix : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v28_unknowns :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun
    (_v30_diagonal : ((∀ (_v29_diagonal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((_v27_matrix _v29_diagonal _v29_diagonal) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) : Prop)) => (fun (_v33_upperFaces : ((∀ (_v31_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((∀ (_v32_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v31_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v32_column)) →
    ((_v27_matrix _v31_row _v32_column) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) : Prop)) :
    Prop)) : Prop)) => (fun (_v34_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (fun (_v35_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v27_matrix _v34_row _v35_column) ((fun (_v36_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v37_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v27_matrix _v36_row _v37_column) (_v28_unknowns
    _v37_column))))) _v35_column)))) = (_v28_unknowns _v34_row)) _v34_row)))))) (fun (_v38_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v50_previousTrial : (∀ (_v39_matrix :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    _v38_previousTrialBound) _v38_previousTrialBound)), (∀ (_v40_unknowns : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_K _v38_previousTrialBound)), (∀ (_v42_diagonal : ((∀ (_v41_diagonal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)), ((_v39_matrix _v41_diagonal _v41_diagonal) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring))) : Prop)), (∀ (_v45_upperFaces : ((∀ (_v43_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)), ((∀ (_v44_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_previousTrialBound _v43_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_previousTrialBound _v44_column)) → ((_v39_matrix _v43_row
    _v44_column) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) : Prop)) : Prop)) : Prop)), ((∀
    (_v46_solvedRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v47_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound _v39_matrix _v46_solvedRow _v47_column) ((fun (_v48_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v49_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v39_matrix _v48_row _v49_column) (_v40_unknowns
    _v49_column))))) _v47_column)))) = (_v40_unknowns _v46_solvedRow))) : Prop)))))) => (fun (_v51_matrix :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) => (fun (_v52_unknowns :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (fun (_v54_diagonal : ((∀ (_v53_diagonal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))), ((_v51_matrix _v53_diagonal _v53_diagonal)
    = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring))) : Prop)) => (fun (_v57_upperFaces : ((∀ (_v55_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))), ((∀ (_v56_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) _v55_row)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) _v56_column)) → ((_v51_matrix _v55_row
    _v56_column) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) : Prop)) : Prop)) : Prop)) => (fun
    (_v58_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (xmlSumElim% ((fun (_v59_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound) = _v58_row)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound) (fun (_v60_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v61_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) _v51_matrix _v60_replaceCoordinate _v61_column) ((fun (_v62_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v63_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v62_row
    _v63_column) (_v52_unknowns _v63_column))))) _v61_column)))) = (_v52_unknowns _v60_replaceCoordinate))) (@Eq.ndrec _v1_K ((fun
    (_v64_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v65_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v64_row
    _v65_column) (_v52_unknowns _v65_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (fun (_v66_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v67_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) _v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    _v67_column) ((fun (_v68_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v69_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v68_row _v69_column) (_v52_unknowns
    _v69_column))))) _v67_column)))) _v66_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v70_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v71_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v72_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v71_row
    _v72_column) (_v52_unknowns _v72_column))))) _v70_column) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound) _v70_column)))) (fun (_v73_replaceCoordinate
    : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v74_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) _v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    _v74_column) ((fun (_v75_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v76_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v75_row _v76_column) (_v52_unknowns
    _v76_column))))) _v74_column)))) _v73_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v77_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound) _v77_column) ((fun
    (_v78_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v79_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v78_row
    _v79_column) (_v52_unknowns _v79_column))))) _v77_column))) (fun (_v80_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v81_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v82_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v81_row
    _v82_column) (_v52_unknowns _v82_column))))) _v80_column) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound) _v80_column))) (fun (_v83_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound) _v83_column) ((fun
    (_v84_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v85_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v84_row
    _v85_column) (_v52_unknowns _v85_column))))) _v83_column)))) ((fun (_v86_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v87_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v86_row
    _v87_column) (_v52_unknowns _v87_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.sum_weightedDelta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v88_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v89_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v88_row
    _v89_column) (_v52_unknowns _v89_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))) (_v52_unknowns (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v90_replaceCoordinate : _v1_K) => (@Eq _v1_K
    ((fun (_v91_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v92_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v91_row
    _v92_column) (_v52_unknowns _v92_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    _v90_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v93_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v93_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v93_tailColumn)))))) (fun
    (_v94_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v95_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v96_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v95_row _v96_column) (_v52_unknowns
    _v96_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) _v94_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v97_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v97_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v97_tailColumn)))))) (fun
    (_v98_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v99_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v100_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v99_row _v100_column) (_v52_unknowns
    _v100_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) _v98_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_K _v2_ring _v38_previousTrialBound (fun (_v101_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound) _v101_column) (_v52_unknowns _v101_column))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v102_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v102_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v102_tailColumn)))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) (fun (_v103_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v104_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v104_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v104_tailColumn))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v103_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v105_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v105_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v105_tailColumn)))))))) rfl (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (_v52_unknowns (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) (fun
    (_v106_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v106_replaceCoordinate)) (@Eq.ndrec _v1_K
    (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (fun (_v107_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v107_replaceCoordinate (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (_v54_diagonal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v108_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v108_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v108_tailColumn))))) (fun
    (_v109_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (_v52_unknowns (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v110_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v110_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v110_tailColumn))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) _v109_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v111_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (fun (_v112_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v113_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v113_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v113_tailColumn)))))
    _v112_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring _v38_previousTrialBound
    (fun (_v114_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v114_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v114_tailColumn)))) (fun (_v115_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v116_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (_v52_unknowns (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v116_tailColumn))) (fun (_v117_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v116_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v116_tailColumn))) _v117_replaceCoordinate))
    (@Eq.ndrec _v1_K (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v116_tailColumn)) (fun
    (_v118_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v116_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v116_tailColumn)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v118_replaceCoordinate (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v116_tailColumn))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v57_upperFaces
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v116_tailColumn) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_previousTrialBound _v116_tailColumn)) (fun (_v119_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v119_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v38_previousTrialBound _v116_tailColumn) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_previousTrialBound _v116_tailColumn)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v116_tailColumn))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v116_tailColumn)) (fun (_v120_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v120_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v116_tailColumn)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v38_previousTrialBound _v116_tailColumn)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fsucc
    _v38_previousTrialBound _v116_tailColumn))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v116_tailColumn))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_const_zero _v1_K _v2_ring _v38_previousTrialBound)))) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v58_row _v59_firstIndex))) ((fun
    (_v122_laterIndex : (PSigma (fun (_v121_tailOrdinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v121_tailOrdinal) = _v58_row)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound (PSigma.fst _v122_laterIndex)) (fun
    (_v123_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v124_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) _v51_matrix _v123_replaceCoordinate
    _v124_column) ((fun (_v125_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v126_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v125_row _v126_column) (_v52_unknowns
    _v126_column))))) _v124_column)))) = (_v52_unknowns _v123_replaceCoordinate))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v127_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v128_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v129_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v128_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v129_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v127_column) ((fun (_v130_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v131_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v132_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v133_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v132_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v133_tailColumn)))) _v130_row _v131_column)
    ((fun (_v134_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v134_tailIndex))) _v131_column)))))
    _v127_column)))) (fun (_v135_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v136_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) _v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    (PSigma.fst _v122_laterIndex)) _v136_column) ((fun (_v137_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v138_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v137_row _v138_column) (_v52_unknowns
    _v138_column))))) _v136_column)))) _v135_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v139_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v140_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v141_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v142_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v143_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v142_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v143_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v141_column) ((fun (_v144_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v144_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v141_column)))
    _v140_column) ((fun (_v145_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v146_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v145_row _v146_column) (_v52_unknowns
    _v146_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v139_column) ((fun
    (_v147_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v148_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v149_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v148_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v149_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v147_column) ((fun (_v150_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v151_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v152_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v151_row _v152_column) (_v52_unknowns
    _v152_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v150_column)))
    _v147_column))) _v139_column)))) (fun (_v153_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v154_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) _v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound (PSigma.fst _v122_laterIndex)) _v154_column)
    ((fun (_v155_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v156_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v155_row
    _v156_column) (_v52_unknowns _v156_column))))) _v154_column)))) _v153_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v38_previousTrialBound (fun (_v157_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v158_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v159_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v160_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v159_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v160_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v158_column) ((fun (_v161_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v161_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v158_column)))
    _v157_column) ((fun (_v162_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v163_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v162_row _v163_column) (_v52_unknowns
    _v163_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v164_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v165_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v166_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v165_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v166_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v164_column) ((fun (_v167_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v168_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v169_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v168_row _v169_column) (_v52_unknowns
    _v169_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v167_column)))
    _v164_column))))) (fun (_v170_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v171_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) _v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    (PSigma.fst _v122_laterIndex)) _v171_column) ((fun (_v172_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v173_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v172_row _v173_column) (_v52_unknowns
    _v173_column))))) _v171_column)))) _v170_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v174_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v175_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v176_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v175_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v176_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v174_column) ((fun (_v177_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v177_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v174_column))))) ((fun
    (_v178_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v179_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v178_row
    _v179_column) (_v52_unknowns _v179_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun
    (_v180_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v181_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v182_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v181_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v182_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v180_column) ((fun (_v183_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v184_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v185_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v184_row _v185_column) (_v52_unknowns
    _v185_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v183_column)))
    _v180_column))))) (fun (_v186_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v187_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) _v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    (PSigma.fst _v122_laterIndex)) _v187_column) ((fun (_v188_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v189_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v188_row _v189_column) (_v52_unknowns
    _v189_column))))) _v187_column)))) _v186_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_K
    _v2_ring _v38_previousTrialBound (fun (_v190_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) _v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound (PSigma.fst _v122_laterIndex)) _v190_column)
    ((fun (_v191_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v192_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v191_row
    _v192_column) (_v52_unknowns _v192_column))))) _v190_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v193_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v194_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v195_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v196_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v195_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v196_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v194_column) ((fun (_v197_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v197_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v194_column)))
    _v193_column) ((fun (_v198_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v199_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v198_row _v199_column) (_v52_unknowns
    _v199_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v200_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v201_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v202_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v201_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v202_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v200_column) ((fun (_v203_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v204_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v205_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v204_row _v205_column) (_v52_unknowns
    _v205_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v203_column)))
    _v200_column))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v38_previousTrialBound (fun (_v206_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v207_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v208_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v207_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v208_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v206_column) ((fun (_v209_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v209_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v206_column))))) ((fun
    (_v210_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v211_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v210_row
    _v211_column) (_v52_unknowns _v211_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))) (fun (_v212_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v213_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v214_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v215_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v214_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v215_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v213_column) ((fun (_v216_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v216_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v213_column))))) ((fun
    (_v217_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v218_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v217_row
    _v218_column) (_v52_unknowns _v218_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun
    (_v219_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v220_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v221_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v220_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v221_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v219_column) ((fun (_v222_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v223_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v224_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v223_row _v224_column) (_v52_unknowns
    _v224_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v222_column)))
    _v219_column))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v212_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v225_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v226_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v227_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v226_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v227_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v225_column) ((fun (_v228_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v229_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v230_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v229_row _v230_column) (_v52_unknowns
    _v230_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v228_column)))
    _v225_column))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun
    (_v231_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v232_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v233_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v234_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v233_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v234_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v232_column) ((fun (_v235_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v235_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v232_column)))
    _v231_column) ((fun (_v236_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v237_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v236_row _v237_column) (_v52_unknowns
    _v237_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v38_previousTrialBound (fun (_v238_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v239_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v240_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v241_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v240_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v241_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v239_column) ((fun (_v242_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v242_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v239_column)))
    _v238_column) ((fun (_v243_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v244_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v243_row _v244_column) (_v52_unknowns
    _v244_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))) (fun
    (_v245_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v38_previousTrialBound (fun (_v246_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v247_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v248_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v247_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v248_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v246_column) ((fun (_v249_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v249_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v246_column))))) ((fun
    (_v250_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v251_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v250_row
    _v251_column) (_v52_unknowns _v251_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))) _v245_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v252_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v253_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v254_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v253_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v254_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v252_column) ((fun (_v255_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v255_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v252_column)))) ((fun
    (_v256_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v257_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v256_row
    _v257_column) (_v52_unknowns _v257_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))) (fun (_v258_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v259_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v260_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v261_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v260_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v261_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v259_column) ((fun (_v262_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v262_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v259_column))))) ((fun
    (_v263_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v264_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v263_row
    _v264_column) (_v52_unknowns _v264_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))) _v258_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v265_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v266_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v267_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v266_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v267_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v265_column) ((fun (_v268_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v268_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v265_column)))) ((fun
    (_v269_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v270_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v269_row
    _v270_column) (_v52_unknowns _v270_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v271_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v272_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v273_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v274_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v273_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v274_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v272_column) ((fun (_v275_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v275_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v272_column)))
    _v271_column) ((fun (_v276_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v277_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v276_row _v277_column) (_v52_unknowns
    _v277_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v38_previousTrialBound (fun (_v278_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v279_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v280_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v279_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v280_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v278_column) ((fun (_v281_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v281_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v278_column)))) ((fun
    (_v282_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v283_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v282_row
    _v283_column) (_v52_unknowns _v283_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))) (fun (_v284_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v285_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v286_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v287_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v286_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v287_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v285_column) ((fun (_v288_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v288_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v285_column)))) ((fun
    (_v289_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v290_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v289_row
    _v290_column) (_v52_unknowns _v290_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v284_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v291_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v292_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v293_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v294_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v293_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v294_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v292_column) ((fun (_v295_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v295_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v292_column)))
    _v291_column) ((fun (_v296_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v297_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v296_row _v297_column) (_v52_unknowns
    _v297_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v1_K _v2_ring _v38_previousTrialBound (fun (_v298_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v299_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v300_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v299_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v300_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v298_column) ((fun (_v301_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v301_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v298_column))) ((fun
    (_v302_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v303_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v302_row
    _v303_column) (_v52_unknowns _v303_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun
    (_v304_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v305_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v306_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v307_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v306_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v307_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v305_column) ((fun (_v308_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v308_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v305_column)))
    _v304_column) ((fun (_v309_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v310_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v309_row _v310_column) (_v52_unknowns
    _v310_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v311_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v312_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v313_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v314_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v313_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v314_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v312_column) ((fun (_v315_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v315_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v312_column)))
    _v311_column) ((fun (_v316_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v317_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v316_row _v317_column) (_v52_unknowns
    _v317_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))) (fun
    (_v318_replaceCoordinate : _v1_K) => (@Eq _v1_K _v318_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring _v38_previousTrialBound (fun (_v319_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v320_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v321_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v322_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v321_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v322_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v320_column) ((fun (_v323_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v323_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v320_column)))
    _v319_column) ((fun (_v324_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v325_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v324_row _v325_column) (_v52_unknowns
    _v325_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v38_previousTrialBound (fun (_v326_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v327_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v328_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v329_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v328_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v329_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v327_column) ((fun (_v330_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v330_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v327_column)))
    _v326_column) ((fun (_v331_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v332_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v331_row _v332_column) (_v52_unknowns
    _v332_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_neg _v1_K _v2_ring _v38_previousTrialBound (fun (_v333_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v334_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v335_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v336_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v335_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v336_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v334_column) ((fun (_v337_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v337_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v334_column)))
    _v333_column) ((fun (_v338_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v339_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v338_row _v339_column) (_v52_unknowns
    _v339_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v340_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v341_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v342_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v343_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v344_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v343_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v344_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v342_column) ((fun (_v345_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v345_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v342_column)))
    _v341_column) ((fun (_v346_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v347_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v346_row _v347_column) (_v52_unknowns
    _v347_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v340_column) ((fun
    (_v348_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v349_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v350_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v349_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v350_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v348_column) ((fun (_v351_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v352_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v353_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v352_row _v353_column) (_v52_unknowns
    _v353_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v351_column)))
    _v348_column))) _v340_column)))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v354_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v355_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v356_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v357_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v358_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v357_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v358_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v356_column) ((fun (_v359_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v359_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v356_column)))
    _v355_column) ((fun (_v360_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v361_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v360_row _v361_column) (_v52_unknowns
    _v361_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v354_column) ((fun
    (_v362_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v363_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v364_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v363_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v364_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v362_column) ((fun (_v365_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v366_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v367_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v366_row _v367_column) (_v52_unknowns
    _v367_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v365_column)))
    _v362_column))) _v354_column)))) (fun (_v368_replaceCoordinate : _v1_K) => (@Eq _v1_K _v368_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v369_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v370_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v371_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v372_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v373_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v372_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v373_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v371_column) ((fun (_v374_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v374_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v371_column)))
    _v370_column) ((fun (_v375_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v376_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v375_row _v376_column) (_v52_unknowns
    _v376_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v369_column) ((fun
    (_v377_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v378_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v379_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v378_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v379_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v377_column) ((fun (_v380_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v381_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v382_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v381_row _v382_column) (_v52_unknowns
    _v382_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v380_column)))
    _v377_column))) _v369_column)))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v383_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v384_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v385_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v386_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v385_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v386_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v384_column) ((fun (_v387_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v387_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v384_column)))
    _v383_column) ((fun (_v388_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v389_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v388_row _v389_column) (_v52_unknowns
    _v389_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v390_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v391_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v392_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v391_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v392_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v390_column) ((fun (_v393_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v394_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v395_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v394_row _v395_column) (_v52_unknowns
    _v395_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v393_column)))
    _v390_column))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_add _v1_K _v2_ring _v38_previousTrialBound (fun
    (_v396_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v397_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v398_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v399_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v398_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v399_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v397_column) ((fun (_v400_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v400_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v397_column)))
    _v396_column) ((fun (_v401_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v402_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v401_row _v402_column) (_v52_unknowns
    _v402_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) (fun (_v403_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v404_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v405_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v404_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v405_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v403_column) ((fun (_v406_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v407_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v408_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v407_row _v408_column) (_v52_unknowns
    _v408_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v406_column)))
    _v403_column)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun
    (_v409_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v410_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v411_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v410_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v411_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v409_column) ((fun (_v412_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v413_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v414_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v415_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v414_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v415_tailColumn)))) _v412_row _v413_column)
    ((fun (_v416_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v416_tailIndex))) _v413_column)))))
    _v409_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring _v38_previousTrialBound (fun
    (_v417_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v418_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v419_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v420_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v421_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v420_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v421_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v419_column) ((fun (_v422_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v422_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v419_column)))
    _v418_column) ((fun (_v423_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v424_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v423_row _v424_column) (_v52_unknowns
    _v424_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v417_column) ((fun
    (_v425_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v426_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v427_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v426_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v427_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v425_column) ((fun (_v428_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v429_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v430_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v429_row _v430_column) (_v52_unknowns
    _v430_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v428_column)))
    _v425_column))) _v417_column))) (fun (_v431_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v432_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v433_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v432_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v433_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v431_column) ((fun (_v434_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v435_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v436_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v437_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v436_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v437_tailColumn)))) _v434_row _v435_column)
    ((fun (_v438_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v438_tailIndex))) _v435_column)))))
    _v431_column))) (fun (_v439_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v440_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v441_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v440_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v441_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v442_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => ((fun (_v443_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v444_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v443_row
    _v444_column) (_v52_unknowns _v444_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v442_column))) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v445_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v445_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v446_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v447_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v446_row
    _v447_column) (_v52_unknowns _v447_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))))) (fun (_v448_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v449_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v450_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v451_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v452_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v453_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v452_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v453_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v451_column) ((fun (_v454_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v454_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v451_column)))
    _v450_column) ((fun (_v455_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v456_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v455_row _v456_column) (_v52_unknowns
    _v456_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v449_column) ((fun
    (_v457_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v458_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v459_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v458_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v459_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v457_column) ((fun (_v460_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v461_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v462_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v461_row _v462_column) (_v52_unknowns
    _v462_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v460_column)))
    _v457_column))) _v449_column))) _v439_column) _v448_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v463_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v464_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v463_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v464_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v465_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v466_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v467_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v466_row _v467_column) (_v52_unknowns
    _v467_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v465_column)))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K
    _v2_ring _v38_previousTrialBound (fun (_v468_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (fun (_v469_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v468_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v469_tailColumn))))
    (PSigma.fst _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v470_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v470_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v471_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v472_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v471_row
    _v472_column) (_v52_unknowns _v472_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))))) (fun (_v473_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v474_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v475_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v476_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v477_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v478_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v477_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v478_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v476_column) ((fun (_v479_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v479_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v476_column)))
    _v475_column) ((fun (_v480_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v481_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v480_row _v481_column) (_v52_unknowns
    _v481_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v474_column) ((fun
    (_v482_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v483_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v484_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v483_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v484_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v482_column) ((fun (_v485_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v486_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v487_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v486_row _v487_column) (_v52_unknowns
    _v487_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v485_column)))
    _v482_column))) _v474_column))) _v439_column) _v473_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v488_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v489_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v488_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v489_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v490_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v491_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v492_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v491_row _v492_column) (_v52_unknowns
    _v492_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v490_column)))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v493_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v494_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v493_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v494_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v495_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v495_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v496_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v497_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v496_row
    _v497_column) (_v52_unknowns _v497_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))))) (fun (_v498_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v499_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v500_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v501_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v502_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v503_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v502_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v503_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v501_column) ((fun (_v504_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v504_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v501_column)))
    _v500_column) ((fun (_v505_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v506_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v505_row _v506_column) (_v52_unknowns
    _v506_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v499_column) ((fun
    (_v507_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v508_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v509_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v508_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v509_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v507_column) ((fun (_v510_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v511_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v512_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v511_row _v512_column) (_v52_unknowns
    _v512_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v510_column)))
    _v507_column))) _v499_column))) _v439_column) _v498_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v513_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v514_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v513_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v514_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v515_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v515_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v516_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v517_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v516_row
    _v517_column) (_v52_unknowns _v517_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v518_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v519_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v518_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v519_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v520_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v521_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v522_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v521_row _v522_column) (_v52_unknowns
    _v522_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v520_column)))
    _v439_column))) (fun (_v523_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v524_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v525_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v526_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v527_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v528_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v527_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v528_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v526_column) ((fun (_v529_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v529_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v526_column)))
    _v525_column) ((fun (_v530_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v531_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v530_row _v531_column) (_v52_unknowns
    _v531_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v524_column) ((fun
    (_v532_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v533_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v534_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v533_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v534_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v532_column) ((fun (_v535_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v536_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v537_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v536_row _v537_column) (_v52_unknowns
    _v537_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v535_column)))
    _v532_column))) _v524_column))) _v439_column) _v523_replaceCoordinate)) (@Eq.ndrec _v1_K ((fun (_v538_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v539_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v540_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v541_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v540_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v541_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v539_column) ((fun (_v542_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v542_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v539_column)))
    _v538_column) ((fun (_v543_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v544_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v543_row _v544_column) (_v52_unknowns
    _v544_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v439_column) (fun
    (_v545_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun
    (_v546_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v547_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v548_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v549_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v548_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v549_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v547_column) ((fun (_v550_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v550_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v547_column)))
    _v546_column) ((fun (_v551_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v552_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v551_row _v552_column) (_v52_unknowns
    _v552_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v439_column)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v553_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v554_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v553_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v554_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v555_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v556_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v557_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v556_row _v557_column) (_v52_unknowns
    _v557_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v555_column)))
    _v439_column))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v545_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v558_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v559_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v558_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v559_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v560_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v561_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v562_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v561_row _v562_column) (_v52_unknowns
    _v562_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v560_column)))
    _v439_column))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v563_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v564_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v563_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v564_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v565_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v565_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v566_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v567_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v566_row
    _v567_column) (_v52_unknowns _v567_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v568_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v569_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v568_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v569_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v570_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v570_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column)) ((fun
    (_v571_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v572_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v571_row
    _v572_column) (_v52_unknowns _v572_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))) (fun (_v573_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v574_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v575_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v574_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v575_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v576_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v576_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column)) ((fun
    (_v577_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v578_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v577_row
    _v578_column) (_v52_unknowns _v578_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring _v573_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v579_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v580_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v579_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v580_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v581_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v581_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v582_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v583_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v582_row
    _v583_column) (_v52_unknowns _v583_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v584_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v585_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v584_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v585_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v586_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v586_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun
    (_v587_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v588_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v587_row
    _v588_column) (_v52_unknowns _v588_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v589_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v590_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v589_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v590_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v591_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v592_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v593_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v592_row _v593_column) (_v52_unknowns
    _v593_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v591_column)))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v594_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v595_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v594_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v595_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v596_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v596_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v597_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v598_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v597_row
    _v598_column) (_v52_unknowns _v598_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_comm _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v599_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v600_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v599_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v600_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v601_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v601_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v602_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v603_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v602_row
    _v603_column) (_v52_unknowns _v603_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v604_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v605_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v604_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v605_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v606_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v607_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v608_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v607_row _v608_column) (_v52_unknowns
    _v608_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v606_column)))
    _v439_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v609_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v610_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v609_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v610_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v611_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v612_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v613_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v612_row _v613_column) (_v52_unknowns
    _v613_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v611_column)))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K
    _v2_ring _v38_previousTrialBound (fun (_v614_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (fun (_v615_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v614_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v615_tailColumn))))
    (PSigma.fst _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v616_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v616_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v617_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v618_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v617_row
    _v618_column) (_v52_unknowns _v618_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v619_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v620_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v619_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v620_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v621_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v621_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v622_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v623_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v622_row
    _v623_column) (_v52_unknowns _v623_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) (fun (_v624_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v625_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v626_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v625_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v626_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v627_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v628_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v629_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v628_row _v629_column) (_v52_unknowns
    _v629_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v627_column)))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v630_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v631_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v630_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v631_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v632_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v632_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v633_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v634_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v633_row
    _v634_column) (_v52_unknowns _v634_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v635_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v636_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v635_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v636_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v637_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v638_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v639_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v638_row _v639_column) (_v52_unknowns
    _v639_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v637_column)))
    _v439_column)) _v624_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v640_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v641_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v640_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v641_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v642_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v642_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v643_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v644_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v643_row
    _v644_column) (_v52_unknowns _v644_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v645_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v646_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v645_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v646_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v647_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v647_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v648_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v649_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v648_row
    _v649_column) (_v52_unknowns _v649_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) (fun (_v650_replaceCoordinate : _v1_K) => (@Eq _v1_K _v650_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v651_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v652_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v651_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v652_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v653_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v653_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v654_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v655_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v654_row
    _v655_column) (_v52_unknowns _v655_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v656_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v657_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v656_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v657_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v658_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v658_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v659_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v660_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v659_row
    _v660_column) (_v52_unknowns _v660_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_neg _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v661_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v662_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v661_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v662_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v663_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v663_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v664_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v665_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v664_row
    _v665_column) (_v52_unknowns _v665_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v666_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v667_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v666_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v667_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v668_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => ((fun (_v669_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v670_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v669_row
    _v670_column) (_v52_unknowns _v670_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v668_column))) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v671_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v671_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v672_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v673_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v672_row
    _v673_column) (_v52_unknowns _v673_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v674_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v675_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v674_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v675_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v676_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => ((fun (_v677_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v678_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v677_row
    _v678_column) (_v52_unknowns _v678_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v676_column))) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v679_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v679_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v680_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v681_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v680_row
    _v681_column) (_v52_unknowns _v681_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))))) (fun (_v682_replaceCoordinate : _v1_K) => (@Eq _v1_K _v682_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v683_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v684_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v683_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v684_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v685_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => ((fun (_v686_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v687_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v686_row
    _v687_column) (_v52_unknowns _v687_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v685_column))) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v688_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v688_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v689_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v690_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v689_row
    _v690_column) (_v52_unknowns _v690_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v691_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v692_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v691_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v692_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v693_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v694_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v695_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v694_row _v695_column) (_v52_unknowns
    _v695_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v693_column)))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K
    _v2_ring _v38_previousTrialBound (fun (_v696_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (fun (_v697_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v696_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v697_tailColumn))))
    (PSigma.fst _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v698_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v698_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v699_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v700_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v699_row
    _v700_column) (_v52_unknowns _v700_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.left_distrib _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v701_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v702_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v701_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v702_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v703_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => ((fun (_v704_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v705_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v704_row _v705_column) (_v52_unknowns
    _v705_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v703_column)))
    _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v706_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v706_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v707_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v708_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v707_row
    _v708_column) (_v52_unknowns _v708_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v709_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v710_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v709_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v710_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) ((fun (_v711_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v712_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v713_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v714_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v713_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v714_tailColumn)))) _v711_row _v712_column)
    ((fun (_v715_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v715_tailIndex))) _v712_column)))))
    _v439_column)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v716_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => ((fun (_v717_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v718_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v717_row
    _v718_column) (_v52_unknowns _v718_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v716_column))) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v719_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v719_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v720_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v721_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v720_row
    _v721_column) (_v52_unknowns _v721_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) (fun (_v722_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v38_previousTrialBound (fun (_v723_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (fun (_v724_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v723_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v724_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v725_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => ((fun (_v726_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v727_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v726_row
    _v727_column) (_v52_unknowns _v727_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v725_column))) _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v728_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v728_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v439_column) ((fun (_v729_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v730_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v729_row
    _v730_column) (_v52_unknowns _v730_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v38_previousTrialBound (fun (_v731_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v732_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v731_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v732_tailColumn)))) (PSigma.fst
    _v122_laterIndex) _v439_column) _v722_replaceCoordinate))) rfl ((fun (_v733_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v734_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v735_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v736_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v735_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v736_tailColumn)))) _v733_row _v734_column)
    ((fun (_v737_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v737_tailIndex))) _v734_column)))))
    _v439_column) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) ((fun (_v738_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v739_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v740_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v741_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v740_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v741_tailColumn)))) _v738_row _v739_column)
    ((fun (_v742_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v742_tailIndex))) _v739_column)))))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) (fun (_v743_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v744_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v745_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v744_row
    _v745_column) (_v52_unknowns _v745_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) ((fun (_v746_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v747_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v746_row
    _v747_column) (_v52_unknowns _v747_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) _v743_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring ((fun (_v748_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v749_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v748_row _v749_column) (_v52_unknowns
    _v749_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) (fun (_v750_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v751_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v752_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v751_row
    _v752_column) (_v52_unknowns _v752_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) ((fun (_v753_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v754_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v753_row
    _v754_column) (_v52_unknowns _v754_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) _v750_replaceCoordinate)) (@Eq.ndrec _v1_K ((fun (_v755_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v756_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v755_row
    _v756_column) (_v52_unknowns _v756_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)) (fun (_v757_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v758_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v759_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v758_row
    _v759_column) (_v52_unknowns _v759_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) ((fun (_v760_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v761_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v760_row
    _v761_column) (_v52_unknowns _v761_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v762_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v763_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v762_row
    _v763_column) (_v52_unknowns _v763_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) _v757_replaceCoordinate))))) rfl
    (_v52_unknowns (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v764_replaceCoordinate : _v1_K) => (@Eq _v1_K
    ((fun (_v765_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v766_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v765_row
    _v766_column) (_v52_unknowns _v766_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v38_previousTrialBound)) _v764_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring (_v52_unknowns (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v767_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v767_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v767_tailColumn)))))) (fun
    (_v768_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v769_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v770_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v769_row _v770_column) (_v52_unknowns
    _v770_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) _v768_replaceCoordinate))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v771_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v771_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v771_tailColumn)))))) (fun
    (_v772_replaceCoordinate : _v1_K) => (@Eq _v1_K ((fun (_v773_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v774_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v773_row _v774_column) (_v52_unknowns
    _v774_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) _v772_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_K _v2_ring _v38_previousTrialBound (fun (_v775_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound) _v775_column) (_v52_unknowns _v775_column))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v776_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v776_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v776_tailColumn)))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) (fun (_v777_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v778_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v778_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v778_tailColumn))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v777_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v779_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v779_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v779_tailColumn)))))))) rfl (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (_v52_unknowns (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) (fun
    (_v780_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) _v780_replaceCoordinate)) (@Eq.ndrec _v1_K
    (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (fun (_v781_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v781_replaceCoordinate (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (_v54_diagonal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v782_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v782_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v782_tailColumn))))) (fun
    (_v783_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (_v52_unknowns (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v784_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v784_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v784_tailColumn))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) _v783_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v785_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) (fun (_v786_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v787_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v787_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v787_tailColumn)))))
    _v786_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring _v38_previousTrialBound
    (fun (_v788_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v788_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v788_tailColumn)))) (fun (_v789_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v790_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (_v52_unknowns (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v790_tailColumn))) (fun (_v791_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v790_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v790_tailColumn))) _v791_replaceCoordinate))
    (@Eq.ndrec _v1_K (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v790_tailColumn)) (fun
    (_v792_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v790_tailColumn)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v790_tailColumn)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v792_replaceCoordinate (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v790_tailColumn))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v57_upperFaces
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v790_tailColumn) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_previousTrialBound _v790_tailColumn)) (fun (_v793_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v793_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v38_previousTrialBound _v790_tailColumn) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_previousTrialBound _v790_tailColumn)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v790_tailColumn))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v790_tailColumn)) (fun (_v794_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v794_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v790_tailColumn)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v38_previousTrialBound _v790_tailColumn)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fsucc
    _v38_previousTrialBound _v790_tailColumn))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v790_tailColumn))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_const_zero _v1_K _v2_ring _v38_previousTrialBound)))) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_K _v2_ring (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) ((fun (_v795_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v796_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v797_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v798_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v797_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v798_tailColumn)))) _v795_row _v796_column)
    ((fun (_v799_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v799_tailIndex))) _v796_column)))))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) (@Eq.ndrec _v1_K ((fun (_v800_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound) (fun (_v801_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v800_row
    _v801_column) (_v52_unknowns _v801_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v439_column)) (fun (_v802_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring ((fun (_v803_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (fun (_v804_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix _v803_row _v804_column) (_v52_unknowns
    _v804_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v802_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) ((fun (_v805_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v806_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v807_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v808_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v807_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v808_tailColumn)))) _v805_row _v806_column)
    ((fun (_v809_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v809_tailIndex))) _v806_column)))))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_succ _v1_K _v2_ring _v38_previousTrialBound (fun
    (_v810_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column) _v810_column) (_v52_unknowns
    _v810_column)))))) ((fun (_v811_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v812_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v813_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v814_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v813_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v814_tailColumn)))) _v811_row _v812_column)
    ((fun (_v815_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v815_tailIndex))) _v812_column)))))
    _v439_column) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v816_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v817_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v818_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v819_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v818_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v819_tailColumn)))) _v816_row _v817_column)
    ((fun (_v820_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v820_tailIndex))) _v817_column)))))
    _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v821_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) ((fun (_v822_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v823_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v824_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v825_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v824_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v825_tailColumn)))) _v822_row _v823_column)
    ((fun (_v826_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v826_tailIndex))) _v823_column)))))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v821_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v827_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v828_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v829_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v830_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v829_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v830_tailColumn)))) _v827_row _v828_column)
    ((fun (_v831_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v831_tailIndex))) _v828_column)))))
    _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))) (fun (_v832_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) ((fun (_v833_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v834_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v835_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v836_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v835_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v836_tailColumn)))) _v833_row _v834_column)
    ((fun (_v837_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v837_tailIndex))) _v834_column)))))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v832_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_K _v2_ring ((fun (_v838_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v839_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v840_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v841_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v840_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v841_tailColumn)))) _v838_row _v839_column)
    ((fun (_v842_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v842_tailIndex))) _v839_column)))))
    _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) (fun (_v843_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) ((fun (_v844_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v845_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v846_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v847_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v846_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v847_tailColumn)))) _v844_row _v845_column)
    ((fun (_v848_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v848_tailIndex))) _v845_column)))))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) _v843_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) ((fun (_v849_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v850_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v851_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v852_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v851_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v852_tailColumn)))) _v849_row _v850_column)
    ((fun (_v853_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v853_tailIndex))) _v850_column)))))
    _v439_column)) (fun (_v854_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) ((fun (_v855_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v856_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v857_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v858_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v857_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v858_tailColumn)))) _v855_row _v856_column)
    ((fun (_v859_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v859_tailIndex))) _v856_column)))))
    _v439_column)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring _v854_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v860_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v861_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v862_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v863_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v862_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v863_tailColumn)))) _v860_row _v861_column)
    ((fun (_v864_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v864_tailIndex))) _v861_column)))))
    _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_comm _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))) ((fun (_v865_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v866_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v867_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v868_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v867_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v868_tailColumn)))) _v865_row _v866_column)
    ((fun (_v869_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v869_tailIndex))) _v866_column)))))
    _v439_column))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v870_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v871_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v872_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v873_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v872_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v873_tailColumn)))) _v870_row _v871_column)
    ((fun (_v874_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v874_tailIndex))) _v871_column)))))
    _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_assoc _v1_K _v2_ring ((fun (_v875_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v876_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v877_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v878_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v877_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v878_tailColumn)))) _v875_row _v876_column)
    ((fun (_v879_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v879_tailIndex))) _v876_column)))))
    _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v880_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v881_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v882_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v883_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v882_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v883_tailColumn)))) _v880_row _v881_column)
    ((fun (_v884_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v884_tailIndex))) _v881_column)))))
    _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))) (fun (_v885_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v886_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v887_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v888_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v889_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v888_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v889_tailColumn)))) _v886_row _v887_column)
    ((fun (_v890_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v890_tailIndex))) _v887_column)))))
    _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_K _v2_ring ((fun (_v891_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v892_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v893_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v894_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v893_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v894_tailColumn)))) _v891_row _v892_column)
    ((fun (_v895_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v895_tailIndex))) _v892_column)))))
    _v439_column) _v885_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_neg _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v439_column)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)) (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v38_previousTrialBound)))))) ((fun (_v896_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v897_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v898_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v899_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v898_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v899_tailColumn)))) _v896_row _v897_column)
    ((fun (_v900_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v900_tailIndex))) _v897_column)))))
    _v439_column) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_K _v2_ring ((fun (_v901_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v38_previousTrialBound (fun (_v902_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v903_tailRow :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v904_tailColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v51_matrix
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v903_tailRow)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v904_tailColumn)))) _v901_row _v902_column)
    ((fun (_v905_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v905_tailIndex))) _v902_column)))))
    _v439_column))))))))) (_v52_unknowns (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    (PSigma.fst _v122_laterIndex))) (_v50_previousTrial (fun (_v906_tailRow : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (fun (_v907_tailColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v38_previousTrialBound)) => (_v51_matrix (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound
    _v906_tailRow) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v907_tailColumn)))) (fun
    (_v908_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v52_unknowns
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v908_tailIndex))) (fun (_v909_diagonal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (_v54_diagonal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v909_diagonal))) (fun (_v910_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v911_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_previousTrialBound)) => (fun (_v912_aboveDiagonal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_previousTrialBound _v910_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_previousTrialBound _v911_column))) => (_v57_upperFaces
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v910_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v911_column) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_previousTrialBound _v911_column)) (fun (_v913_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v910_row))) _v913_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v38_previousTrialBound _v910_row))) (fun (_v914_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v914_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v38_previousTrialBound _v911_column)))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v38_previousTrialBound _v910_row)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_previousTrialBound
    _v911_column) _v912_aboveDiagonal) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v910_row)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_previousTrialBound _v910_row)) (fun (_v915_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v38_previousTrialBound _v910_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v915_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v910_row))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v910_row)) (fun (_v916_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v916_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v910_row)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v38_previousTrialBound _v910_row)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fsucc _v38_previousTrialBound
    _v910_row)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v38_previousTrialBound) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v911_column))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v911_column)) (fun (_v917_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v917_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v38_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v38_previousTrialBound _v911_column)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v38_previousTrialBound _v911_column)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_fsucc _v38_previousTrialBound
    _v911_column))))))) (PSigma.fst _v122_laterIndex))) _v58_row (PSigma.snd _v122_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v38_previousTrialBound _v58_row)))))))))) _v3_size)
    _v4_matrix _v5_unknowns _v7_diagonal _v10_upperFaces)

theorem theNewtonGaussianMatrixHasUnitDiagonal (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_position :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((xmlSumElim% ((fun (_v5_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_position)
    _v4_position)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v6_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_position _v4_position)) => (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_position _v4_position) _v4_position)))
    ((triplingNaturalCutIsAnExecutableDecision _v4_position _v4_position))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)) :=
  (xmlSumRec% ((fun (_v10_sectorDecision : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_position) _v4_position))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_position _v4_position)))) => ((xmlSumElim% ((fun (_v11_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_position)
    _v4_position)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v12_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_position _v4_position)) => (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_position _v4_position) _v4_position))) (_v10_sectorDecision))
    = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)))) ((triplingNaturalCutIsAnExecutableDecision
    _v4_position _v4_position)) ((fun (_v7_insideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_position) _v4_position)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible _v4_position
    _v7_insideSector)))) ((fun (_v8_outsideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v4_position
    _v4_position)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_position _v4_position) (fun (_v9_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_position
    _v4_position) _v4_position) = (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter _v9_rewriteNatural _v4_position))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (theGapAtTheSameNewtonIndexIsZero _v4_position)))))

theorem theNewtonGaussianMatrixIsZeroAboveTheDiagonal (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_row :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_column : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_rowEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_row) _v5_column)) : ((xmlSumElim% ((fun (_v7_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_row) _v5_column)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v8_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_column _v4_row)) => (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_row _v5_column) _v5_column)))
    ((triplingNaturalCutIsAnExecutableDecision _v4_row _v5_column))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring)) :=
  (xmlSumRec% ((fun (_v11_sectorDecision : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_row) _v5_column))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_column _v4_row)))) => ((xmlSumElim% ((fun (_v12_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_row)
    _v5_column)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v13_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_column _v4_row)) => (triplingNewtonGaussianEntry _v1_K _v2_ring
    _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_row _v5_column) _v5_column))) (_v11_sectorDecision)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))) ((triplingNaturalCutIsAnExecutableDecision _v4_row
    _v5_column)) ((fun (_v9_insideSector : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_row) _v5_column)) => rfl)) ((fun (_v10_outsideSector :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_column _v4_row)) => (@False.elim ((triplingNewtonGaussianEntry _v1_K
    _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange _v4_row _v5_column) _v5_column) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible _v4_row
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_row)
    _v5_column _v4_row _v6_rowEarlier _v10_outsideSector))))))

theorem triangularSolvingRecoversTheExactScaledNewtonCoefficients (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_nodeCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_newtonCoefficients :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_K _v4_nodeCount)) : ((∀ (_v6_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring _v4_nodeCount (fun (_v7_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v4_nodeCount (fun (_v8_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v9_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v10_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v8_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v9_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v11_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v9_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v8_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v8_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v9_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v9_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v8_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v9_basis)))))) _v6_basis _v7_column) ((fun (_v12_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring _v4_nodeCount (fun (_v13_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v13_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v13_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v12_node))))))) _v7_column)))) = ((fun (_v14_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v5_newtonCoefficients _v14_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v14_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v14_basis))))) _v6_basis))) : Prop) :=
  (fun (_v15_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodeCount (fun (_v16_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v4_nodeCount (fun (_v17_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v18_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v19_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v17_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v18_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v20_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v18_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v17_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v17_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v18_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v18_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v17_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v18_basis)))))) _v15_basis _v16_column) ((fun (_v21_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring _v4_nodeCount (fun (_v22_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v23_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v24_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v25_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v23_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v24_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v26_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v24_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v23_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v23_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v24_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v24_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v23_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v24_basis)))))) _v21_row _v22_column) ((fun (_v27_basis
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v5_newtonCoefficients _v27_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v27_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v27_basis))))) _v22_column))))) _v16_column)))) (fun (_v28_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodeCount (fun (_v29_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v4_nodeCount (fun (_v30_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v31_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v32_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v30_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v31_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v33_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v31_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v30_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v30_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v31_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v31_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v30_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v31_basis)))))) _v15_basis _v29_column) ((fun (_v34_node
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring _v4_nodeCount (fun (_v35_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v35_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v35_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v34_node))))))) _v29_column)))) _v28_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring _v4_nodeCount (fun (_v36_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v4_nodeCount (fun (_v37_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v38_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v39_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v37_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v38_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v40_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v38_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v37_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v37_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v38_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v38_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v37_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v38_basis)))))) _v15_basis _v36_node) ((fun (_v41_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring _v4_nodeCount (fun (_v42_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v42_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v42_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v41_node))))))) _v36_node))) (fun (_v43_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring _v4_nodeCount (fun (_v44_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v45_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v46_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v44_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v45_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v47_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v45_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v44_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v44_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v45_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v45_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v44_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v45_basis)))))) _v15_basis _v43_node) ((fun (_v48_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring _v4_nodeCount (fun (_v49_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v50_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v51_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v52_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v50_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v51_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v53_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v51_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v50_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v50_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v51_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v51_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v50_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v51_basis)))))) _v48_row _v49_column) ((fun (_v54_basis
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v5_newtonCoefficients _v54_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v54_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v54_basis))))) _v49_column))))) _v43_node))) (fun (_v55_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_nodeCount)) => (@Eq.ndrec _v1_K ((fun (_v56_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodeCount (fun (_v57_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v5_newtonCoefficients _v57_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v57_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v56_node))))))) _v55_node) (fun (_v58_replaceCoordinate
    : _v1_K) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K
    _v2_ring _v4_nodeCount (fun (_v59_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v60_basis
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v61_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v59_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v60_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v62_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v60_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v59_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v59_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v60_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v60_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v59_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v60_basis)))))) _v15_basis _v55_node) ((fun (_v63_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring _v4_nodeCount (fun (_v64_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v64_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v64_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v63_node))))))) _v55_node)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    _v4_nodeCount (fun (_v65_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v66_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v67_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v65_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v66_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v68_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v66_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v65_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v65_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v66_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v66_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v65_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v66_basis)))))) _v15_basis _v55_node)
    _v58_replaceCoordinate))) rfl ((fun (_v69_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring _v4_nodeCount (fun (_v70_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v71_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v72_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v73_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v71_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v72_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v74_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v72_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v71_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v71_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v72_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v72_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v71_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v72_basis)))))) _v69_row _v70_column) ((fun (_v75_basis
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v5_newtonCoefficients _v75_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v75_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v75_basis))))) _v70_column))))) _v55_node) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_K _v2_ring
    _v4_nodeCount (fun (_v76_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v76_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v76_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v55_node))))) (fun (_v77_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring ((fun (_v78_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v79_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v80_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v78_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v79_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v81_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v79_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v78_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v78_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v79_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v79_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v78_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v79_basis)))))) _v55_node _v77_basis) ((fun (_v82_basis
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v5_newtonCoefficients _v82_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v82_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v82_basis))))) _v77_basis))) (fun (_v83_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v84_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v85_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v86_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v84_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v85_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v87_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v85_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v84_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v84_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v85_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v85_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v84_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v85_basis)))))) _v55_node _v83_basis)
    (_v5_newtonCoefficients _v83_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v83_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v83_basis)))) (fun (_v88_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_newtonCoefficients _v83_basis) (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v55_node)))) _v88_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_newtonCoefficients _v83_basis) ((fun (_v89_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_nodeCount)) => (fun (_v90_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun
    (_v91_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v89_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v90_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v92_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v90_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v89_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v89_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v90_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v90_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v89_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v90_basis)))))) _v55_node _v83_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis)))) (fun (_v93_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v83_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v83_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v55_node)))) _v93_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v83_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v94_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v95_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v96_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v94_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v95_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v97_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v95_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v94_node))) => (triplingNewtonGaussianEntry
    _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v94_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v95_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v95_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v94_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v95_basis)))))) _v55_node _v83_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))))) (fun (_v98_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v83_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v83_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v55_node)))) _v98_replaceCoordinate)) (@Eq.ndrec _v1_K
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v83_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v55_node))) (fun (_v99_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v83_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v83_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v55_node))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v83_basis)
    _v99_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v100_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v101_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v102_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v100_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v101_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v103_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v101_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v100_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v100_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v101_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v101_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v100_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v101_basis)))))) _v55_node _v83_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))))
    (actualNewtonEvaluationFactorsThroughTheUnitTriangularMatrix _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v55_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_newtonCoefficients _v83_basis) ((fun (_v104_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_nodeCount)) => (fun (_v105_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun
    (_v106_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v104_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v105_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v107_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v105_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v104_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v104_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v105_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v105_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v104_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v105_basis)))))) _v55_node _v83_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis)))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_newtonCoefficients _v83_basis) ((fun (_v108_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_nodeCount)) => (fun (_v109_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun
    (_v110_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v108_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v109_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v111_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v109_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v108_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v108_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v109_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v109_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v108_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v109_basis)))))) _v55_node _v83_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis)))) (fun (_v112_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K _v112_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v83_basis) ((fun (_v113_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v114_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v115_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v113_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v114_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v116_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v114_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v113_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v113_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v114_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v114_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v113_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v114_basis)))))) _v55_node _v83_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v83_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v117_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v118_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v119_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v117_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v118_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v120_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v118_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v117_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v117_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v118_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v118_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v117_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v118_basis)))))) _v55_node _v83_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (_v5_newtonCoefficients _v83_basis) ((fun
    (_v121_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v122_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v123_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v121_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v122_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v124_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v122_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v121_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v121_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v122_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v122_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v121_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v122_basis)))))) _v55_node _v83_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring ((fun (_v125_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v126_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v127_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v125_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v126_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v128_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v126_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v125_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v125_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v126_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v126_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v125_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v126_basis)))))) _v55_node _v83_basis)
    (_v5_newtonCoefficients _v83_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v83_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v83_basis)))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients
    _v83_basis) ((fun (_v129_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v130_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v131_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v129_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v130_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v132_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v130_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v129_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v129_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v130_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v130_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v129_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v130_basis)))))) _v55_node _v83_basis)) (fun
    (_v133_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v83_basis) ((fun (_v134_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v135_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v136_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v134_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v135_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v137_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v135_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v134_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v134_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v135_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v135_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v134_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v135_basis)))))) _v55_node _v83_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v133_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v138_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v139_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v140_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v138_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v139_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v141_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v139_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v138_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v138_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v139_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v139_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v138_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v139_basis)))))) _v55_node _v83_basis)
    (_v5_newtonCoefficients _v83_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring
    (_v5_newtonCoefficients _v83_basis) ((fun (_v142_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (fun (_v143_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v144_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v142_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v143_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v145_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v143_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v142_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v142_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v143_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v143_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v142_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v143_basis)))))) _v55_node _v83_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((fun (_v146_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v147_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v148_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v146_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v147_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v149_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v147_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v146_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v146_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v147_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v147_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v146_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v147_basis)))))) _v55_node _v83_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v83_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v83_basis)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring ((fun (_v150_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v151_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v152_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v150_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v151_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v153_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v151_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v150_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v150_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v151_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v151_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v150_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v151_basis)))))) _v55_node _v83_basis)
    (_v5_newtonCoefficients _v83_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v83_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v83_basis)))))))))) ((fun (_v154_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_newtonCoefficients _v154_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v154_basis))
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v154_basis))))) _v15_basis)
    (forwardSubstitutionUndoesTheActualNewtonEvaluationMatrix _v1_K _v2_ring _v4_nodeCount (fun (_v155_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v156_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (xmlSumElim% ((fun (_v157_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v155_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v156_basis))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v158_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v156_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v155_node))) =>
    (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v155_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v156_basis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v156_basis))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v155_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v156_basis)))))) (fun (_v159_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v5_newtonCoefficients _v159_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v159_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount
    _v159_basis))))) (fun (_v160_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) =>
    (theNewtonGaussianMatrixHasUnitDiagonal _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v4_nodeCount _v160_node))) (fun (_v161_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun
    (_v162_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_nodeCount)) => (fun (_v163_above :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v161_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v162_basis))) =>
    (theNewtonGaussianMatrixIsZeroAboveTheDiagonal _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v161_node)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v4_nodeCount _v162_basis) _v163_above)))) _v15_basis)))

theorem clearedInterpolationRecoversTheExactNewtonCoordinateWithNoDivision (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_parameter : _v1_K) (_v4_lastNode :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_K (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) (_v6_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)))
    (_v7_basisInRange : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) _v4_lastNode)) (_v8_unit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring _v3_parameter)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v9_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v10_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v11_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v12_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v10_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v11_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v13_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v11_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v10_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v10_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v11_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v11_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v10_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v11_basis)))))) _v6_basis _v9_column) ((fun (_v14_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v15_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v15_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v15_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v14_node))))))) _v9_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) (_v5_coefficients _v6_basis))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) (fun (_v16_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v17_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v18_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v19_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v20_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v18_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v19_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v21_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v19_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v18_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v18_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v19_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v19_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v18_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v19_basis)))))) _v6_basis _v17_column) ((fun (_v22_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v23_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v23_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v23_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v22_node))))))) _v17_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) _v16_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) (fun (_v24_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v25_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v26_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v27_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v28_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v26_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v27_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v29_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v27_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v26_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v26_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v27_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v27_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v26_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v27_basis)))))) _v6_basis _v25_column) ((fun (_v30_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v31_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v31_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v31_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v30_node))))))) _v25_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) _v24_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v32_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) (fun (_v33_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (fun (_v34_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (xmlSumElim% ((fun (_v35_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v33_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v34_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v36_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v34_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v33_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v33_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v34_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v34_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v33_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v34_basis)))))) _v6_basis _v32_column) ((fun (_v37_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v38_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v38_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v38_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v37_node))))))) _v32_column)))) (fun (_v39_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v40_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (newtonUnitLowerTriangularInverse _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v41_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (fun (_v42_basis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode))) => (xmlSumElim% ((fun (_v43_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v41_node))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v42_basis))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) ((fun (_v44_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v42_basis)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v41_node))) => (triplingNewtonGaussianEntry _v1_K _v2_ring _v3_parameter (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v41_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v42_basis)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v42_basis)))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v41_node) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v42_basis)))))) _v6_basis _v40_column) ((fun (_v45_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) (fun (_v46_basis :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v46_basis)
    (triplingNewtonBasisAtAScalarPoint _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v46_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v45_node))))))) _v40_column)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v39_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))
    (triangularSolvingRecoversTheExactScaledNewtonCoefficients _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v5_coefficients _v6_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))) (fun (_v47_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v47_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) (fun (_v48_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K _v48_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) (_v5_coefficients _v6_basis))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode)) (fun (_v49_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) _v49_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis))))) (fun (_v50_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) _v50_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)))))) (fun (_v51_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) _v51_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))) (fun (_v52_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) _v52_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))))) (fun (_v53_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) _v53_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))) (fun (_v54_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) _v54_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis))))) (fun (_v55_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) _v55_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) (fun (_v56_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) _v56_replaceCoordinate)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))) (fun (_v57_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) _v57_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) (fun (_v58_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) _v58_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))) (fun (_v59_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K _v59_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (fun (_v60_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v60_replaceCoordinate
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)))) (fun (_v61_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (_v5_coefficients _v6_basis) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))) _v61_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))) (fun (_v62_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis) _v62_replaceCoordinate))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) (fun (_v63_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K _v63_replaceCoordinate (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)) (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring
    _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (fun (_v64_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct
    _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v64_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit)) (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis))) (fun (_v65_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (PSigma.fst (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) _v65_replaceCoordinate)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring
    (triplingNewtonTwistIsASignedUnitMonomial _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (PSigma.fst
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (PSigma.snd
    (theSignedNewtonMonomialUsesOnlyTheParameterInverse _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) _v8_unit))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis))))) (fun (_v66_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    _v66_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients
    _v6_basis) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))) (fun (_v67_replaceCoordinate : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (_v5_coefficients _v6_basis)
    _v67_replaceCoordinate))) rfl (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) (@Eq.ndrec _v1_K (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) (fun (_v68_replaceCoordinate :
    _v1_K) => (@Eq _v1_K _v68_replaceCoordinate (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)))) (fun (_v69_replaceCoordinate : _v1_K) => (@Eq _v1_K (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) _v69_replaceCoordinate)) (@Eq.ndrec
    _v1_K (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)))) (fun (_v70_replaceCoordinate : _v1_K) => (@Eq _v1_K (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) _v70_replaceCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v4_lastNode (fun (_v71_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v71_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis))) (fun (_v72_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v72_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))) rfl _v4_lastNode
    (theTriplingGapReconstructsItsUpperIndexExactly _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) _v7_basisInRange)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis))))
    (aNewtonDenominatorSplitsIntoItsActualPrefixAndSuffix _v1_K _v2_ring _v3_parameter
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (fun (_v73_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)) (triplingGapSubtractsInTheOrderedNaturalRange
    _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lastNode) _v6_basis)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis)) (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter _v73_rewriteNatural
    (triplingGapSubtractsInTheOrderedNaturalRange _v4_lastNode (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode)
    _v6_basis) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lastNode) _v6_basis)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (triplingNewtonDifferenceProduct _v1_K _v2_ring
    _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_lastNode) (_v5_coefficients _v6_basis))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring (_v5_coefficients _v6_basis)
    (triplingNewtonDifferenceProduct _v1_K _v2_ring _v3_parameter rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v4_lastNode))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
