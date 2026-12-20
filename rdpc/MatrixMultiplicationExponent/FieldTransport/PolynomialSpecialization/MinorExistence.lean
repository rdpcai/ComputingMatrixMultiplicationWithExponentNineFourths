import rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData
import rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorSemantics.ColumnExpansion
import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence

def retainAColumnOrdinalInOneLargerFiniteRange (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)) :=
  ((fun (_v3_checkedAtDeclarationType : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length))) => _v3_checkedAtDeclarationType)
    ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_trialBound)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_trialBound)))) (fun (_v6_empty : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_empty)) (fun (_v7_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_previousTrial : (∀ (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_previousTrialBound)), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound)))) => (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finExtend _v7_previousTrialBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound) _v9_previousTrial _v10_index)))) _v1_length)
    _v2_index))

theorem enlargingOneColumnAtTheEndPreservesExistingOrdinals (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (retainAColumnOrdinalInOneLargerFiniteRange _v1_length _v2_column)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_length _v2_column)) :=
  ((fun (_v8_congruenceOnNat : (∀ (_v3_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v4_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v6_operation : (∀ (_v5_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)), (∀ (_v7_equality :
    (_v3_naturalA = _v4_naturalB)), ((_v6_operation _v3_naturalA) = (_v6_operation _v4_naturalB))))))) => ((fun
    (_v9_checkedAtDeclarationType : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (retainAColumnOrdinalInOneLargerFiniteRange _v1_length
    _v2_column)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_length _v2_column))) =>
    _v9_checkedAtDeclarationType) ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v11_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v10_trialBound)), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v10_trialBound) (retainAColumnOrdinalInOneLargerFiniteRange
    _v10_trialBound _v11_column)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v10_trialBound _v11_column)))) (fun
    (_v12_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (retainAColumnOrdinalInOneLargerFiniteRange rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_column)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_column))
    _v12_column)) (fun (_v13_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previousTrial :
    (∀ (_v14_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound) (retainAColumnOrdinalInOneLargerFiniteRange _v13_previousTrialBound _v14_column)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v13_previousTrialBound _v14_column)))) => (fun (_v16_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound))) => (xmlSumElim% ((fun (_v17_isFirst : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v13_previousTrialBound) = _v16_column)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousTrialBound) (fun (_v18_pointTransport :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound)) (retainAColumnOrdinalInOneLargerFiniteRange (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound) _v18_pointTransport)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound) _v18_pointTransport))) rfl _v16_column
    _v17_isFirst))) ((fun (_v20_isLater : (PSigma (fun (_v19_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v13_previousTrialBound)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound _v19_tailIndex)
    = _v16_column)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound (PSigma.fst _v20_isLater)) (fun
    (_v21_pointTransport : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound)) (retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound) _v21_pointTransport)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound) _v21_pointTransport))) (_v8_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound) (retainAColumnOrdinalInOneLargerFiniteRange
    _v13_previousTrialBound (PSigma.fst _v20_isLater))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v13_previousTrialBound (PSigma.fst _v20_isLater)) (fun (_v22_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v22_arithmeticArgument)) (_v15_previousTrial (PSigma.fst _v20_isLater))) _v16_column (PSigma.snd _v20_isLater))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v13_previousTrialBound _v16_column)))))) _v1_length)
    _v2_column))) (fun (_v23_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v24_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v26_operation : (∀ (_v25_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v27_equality :
    (_v23_naturalA = _v24_naturalB)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v23_naturalA (fun
    (_v28_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((_v26_operation _v23_naturalA) = (_v26_operation
    _v28_rewriteNatural))) rfl _v24_naturalB _v27_equality))))))

def lastCoordinateOfTheAugmentedRow (_v1_columns : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_columns)) :=
  ((fun (_v2_checkedAtDeclarationType : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_columns))) => _v2_checkedAtDeclarationType)
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_trialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v4_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v5_previousTrial :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_previousTrialBound) _v5_previousTrial))) _v1_columns))

theorem augmentationAtItsLastCoordinateReadsTheRightHandSide (_v1_F : Type) (_v2_columns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v2_columns)) (_v4_rhs : _v1_F) :
    ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow _v1_F _v2_columns _v3_row
    _v4_rhs (lastCoordinateOfTheAugmentedRow _v2_columns)) = _v4_rhs) :=
  ((fun (_v5_checkedAtType : ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    _v1_F _v2_columns _v3_row _v4_rhs (lastCoordinateOfTheAugmentedRow _v2_columns)) = _v4_rhs)) => _v5_checkedAtType)
    ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_entries : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v6_trialBound)), (∀ (_v8_last : _v1_F),
    ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow _v1_F _v6_trialBound
    _v7_entries _v8_last (lastCoordinateOfTheAugmentedRow _v6_trialBound)) = _v8_last)))) (fun (_v9_entries :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun
    (_v10_last : _v1_F) => rfl)) (fun (_v11_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v14_previousTrial : (∀ (_v12_entries : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v11_previousTrialBound)),
    (∀ (_v13_last : _v1_F), ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    _v1_F _v11_previousTrialBound _v12_entries _v13_last (lastCoordinateOfTheAugmentedRow _v11_previousTrialBound)) =
    _v13_last)))) => (fun (_v15_entries : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousTrialBound))) => (fun (_v16_last : _v1_F) =>
    (_v14_previousTrial (fun (_v17_tailPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousTrialBound)) =>
    (_v15_entries (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousTrialBound _v17_tailPosition)))
    _v16_last))))) _v2_columns) _v3_row _v4_rhs))

theorem augmentationPreservesEachOfTheOriginalRowEntries (_v1_F : Type) (_v2_columns :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v2_columns)) (_v4_rhs : _v1_F) (_v5_oldColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_columns)) :
    ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow _v1_F _v2_columns _v3_row
    _v4_rhs (retainAColumnOrdinalInOneLargerFiniteRange _v2_columns _v5_oldColumn)) = (_v3_row _v5_oldColumn)) :=
  ((fun (_v6_checkedAtType : ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    _v1_F _v2_columns _v3_row _v4_rhs (retainAColumnOrdinalInOneLargerFiniteRange _v2_columns _v5_oldColumn)) = (_v3_row
    _v5_oldColumn))) => _v6_checkedAtType) ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v8_entries : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F _v7_trialBound)), (∀ (_v9_last : _v1_F), (∀ (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_trialBound)), ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow _v1_F
    _v7_trialBound _v8_entries _v9_last (retainAColumnOrdinalInOneLargerFiniteRange _v7_trialBound _v10_index)) = (_v8_entries
    _v10_index)))))) (fun (_v11_entries : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v12_last : _v1_F) => (fun (_v13_noIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow _v1_F
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v11_entries _v12_last (retainAColumnOrdinalInOneLargerFiniteRange
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_noIndex)) = (_v11_entries _v13_noIndex)) _v13_noIndex)))) (fun
    (_v14_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v18_previousTrial : (∀ (_v15_entries :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v14_previousTrialBound)), (∀ (_v16_last : _v1_F), (∀ (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previousTrialBound)),
    ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow _v1_F
    _v14_previousTrialBound _v15_entries _v16_last (retainAColumnOrdinalInOneLargerFiniteRange _v14_previousTrialBound
    _v17_index)) = (_v15_entries _v17_index)))))) => (fun (_v19_entries : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    _v1_F (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) => (fun (_v20_last : _v1_F) => (fun
    (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound))) => (xmlSumElim% ((fun (_v22_isFirst : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v14_previousTrialBound) = _v21_index)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v14_previousTrialBound) (fun (_v23_pointTransport :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound) _v19_entries _v20_last
    (retainAColumnOrdinalInOneLargerFiniteRange (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)
    _v23_pointTransport)) = (_v19_entries _v23_pointTransport))) rfl _v21_index _v22_isFirst))) ((fun (_v25_isLater : (PSigma (fun
    (_v24_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previousTrialBound)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previousTrialBound _v24_tailIndex) = _v21_index)))) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previousTrialBound (PSigma.fst
    _v25_isLater)) (fun (_v26_pointTransport : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow _v1_F
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound) _v19_entries _v20_last
    (retainAColumnOrdinalInOneLargerFiniteRange (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousTrialBound)
    _v26_pointTransport)) = (_v19_entries _v26_pointTransport))) (_v18_previousTrial (fun (_v27_tailPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previousTrialBound)) => (_v19_entries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previousTrialBound _v27_tailPosition))) _v20_last (PSigma.fst
    _v25_isLater)) _v21_index (PSigma.snd _v25_isLater)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v14_previousTrialBound _v21_index)))))))) _v2_columns) _v3_row _v4_rhs _v5_oldColumn))

theorem omittingTheLastColumnKeepsThePreviousColumnOrdinals (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_retained : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_length)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (lastCoordinateOfTheAugmentedRow _v1_length) _v2_retained)
    = (retainAColumnOrdinalInOneLargerFiniteRange _v1_length _v2_retained)) :=
  ((fun (_v3_checkedAtDeclarationType : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (lastCoordinateOfTheAugmentedRow _v1_length) _v2_retained)
    = (retainAColumnOrdinalInOneLargerFiniteRange _v1_length _v2_retained))) => _v3_checkedAtDeclarationType)
    ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v4_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v5_retained : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v4_trialBound)), ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_trialBound) (lastCoordinateOfTheAugmentedRow _v4_trialBound)
    _v5_retained) = (retainAColumnOrdinalInOneLargerFiniteRange _v4_trialBound _v5_retained)))) (fun (_v6_empty :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (lastCoordinateOfTheAugmentedRow rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_empty) =
    (retainAColumnOrdinalInOneLargerFiniteRange rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v6_empty)) _v6_empty)) (fun
    (_v7_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v9_previousTrial : (∀ (_v8_retained :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_previousTrialBound)),
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound) (lastCoordinateOfTheAugmentedRow
    _v7_previousTrialBound) _v8_retained) = (retainAColumnOrdinalInOneLargerFiniteRange _v7_previousTrialBound _v8_retained)))) =>
    (fun (_v10_retained : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_previousTrialBound))) => (xmlSumElim% ((fun (_v11_isFirst : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v7_previousTrialBound) = _v10_retained)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v7_previousTrialBound) (fun (_v12_pointTransport :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_previousTrialBound)) (lastCoordinateOfTheAugmentedRow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_previousTrialBound)) _v12_pointTransport) = (retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound) _v12_pointTransport))) rfl _v10_retained
    _v11_isFirst))) ((fun (_v14_isLater : (PSigma (fun (_v13_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v7_previousTrialBound)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v7_previousTrialBound _v13_tailIndex) =
    _v10_retained)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v7_previousTrialBound (PSigma.fst _v14_isLater)) (fun
    (_v15_pointTransport : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_previousTrialBound)) (lastCoordinateOfTheAugmentedRow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_previousTrialBound)) _v15_pointTransport) = (retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound) _v15_pointTransport))) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound) (lastCoordinateOfTheAugmentedRow
    _v7_previousTrialBound) (PSigma.fst _v14_isLater)) (fun (_v16_pointTransport :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_previousTrialBound))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.MatrixDimension.finOmit
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound) (lastCoordinateOfTheAugmentedRow
    _v7_previousTrialBound) (PSigma.fst _v14_isLater))) = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_previousTrialBound) _v16_pointTransport))) rfl
    (retainAColumnOrdinalInOneLargerFiniteRange _v7_previousTrialBound (PSigma.fst _v14_isLater)) (_v9_previousTrial (PSigma.fst
    _v14_isLater))) _v10_retained (PSigma.snd _v14_isLater)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v7_previousTrialBound _v10_retained)))))) _v1_length) _v2_retained))

end rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence

end

namespace rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence

private def keepOrdinal : (n : Nat) → FiniteData.Fin n → FiniteData.Fin (n+1)
  | _, .fzero n => .fzero (n+1)
  | _, .fsucc n i => .fsucc (n+1) (keepOrdinal n i)

@[csimp] private theorem compileKeepOrdinal :
    @retainAColumnOrdinalInOneLargerFiniteRange = keepOrdinal := by
  funext n i
  induction i with
  | fzero => rfl
  | fsucc n i ih => exact congrArg (FiniteData.Fin.fsucc (n+1)) ih

end rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence
