import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.DoublingPath.Part2

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.DoublingPath

theorem oldRecipeFitsExtension (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_newSteps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_newRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps))) (_v8_extension : (PSigma (fun (_v5_embedding :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And ((∀ (_v6_ordinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps) (_v5_embedding _v6_ordinal)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v6_ordinal))) : Prop) ((∀ (_v7_old : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((_v4_newRows (_v5_embedding _v7_old)) = (_v2_rows
    _v7_old))) : Prop))))) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v1_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps) ((PSigma.fst _v8_extension)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v1_steps))) (fun (_v9_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v9_changed (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_newSteps))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps) ((PSigma.fst _v8_extension)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v1_steps))) _v1_steps (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps) ((PSigma.fst _v8_extension)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v1_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v1_steps)) _v1_steps ((And.left (PSigma.snd _v8_extension))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v1_steps)) (theNewRecipeOrdinalIsExactlyTheLengthOfTheOldRecipe _v1_steps)))

opaque recipeExtensionsComposeWithExactOldOrdinalsAndRowReads (_v1_oldSteps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_oldRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))) (_v3_middleSteps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_middleRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_middleSteps))) (_v5_newSteps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_newRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_newSteps))) (_v10_firstExtension : (PSigma (fun (_v7_indexEmbedding
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_middleSteps))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))) => (And ((∀ (_v8_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_middleSteps) (_v7_indexEmbedding _v8_oldPosition)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps) _v8_oldPosition))) : Prop) ((∀ (_v9_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))),
    ((_v4_middleRows (_v7_indexEmbedding _v9_oldPosition)) = (_v2_oldRows _v9_oldPosition))) : Prop))))) (_v14_secondExtension :
    (PSigma (fun (_v11_indexEmbedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_newSteps))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_middleSteps))) => (And ((∀ (_v12_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_middleSteps))),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_newSteps)
    (_v11_indexEmbedding _v12_oldPosition)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_middleSteps) _v12_oldPosition))) : Prop) ((∀ (_v13_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_middleSteps))),
    ((_v6_newRows (_v11_indexEmbedding _v13_oldPosition)) = (_v4_middleRows _v13_oldPosition))) : Prop))))) : (PSigma (fun
    (_v15_indexEmbedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_oldSteps))) => (And ((∀ (_v16_oldPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_newSteps)
    (_v15_indexEmbedding _v16_oldPosition)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps) _v16_oldPosition))) : Prop) ((∀ (_v17_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))),
    ((_v6_newRows (_v15_indexEmbedding _v17_oldPosition)) = (_v2_oldRows _v17_oldPosition))) : Prop)))) :=
  ((fun (_v23_transitivityOfNat : (∀ (_v18_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v19_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v20_naturalC : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v21_leftEquality : (_v18_naturalA = _v19_naturalB)), (∀ (_v22_rightEquality : (_v19_naturalB = _v20_naturalC)),
    (_v18_naturalA = _v20_naturalC))))))) => ((fun (_v27_checkedAtDeclarationType : (PSigma (fun (_v24_indexEmbedding :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_oldSteps))) => (And ((∀ (_v25_oldPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_newSteps)
    (_v24_indexEmbedding _v25_oldPosition)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps) _v25_oldPosition))) : Prop) ((∀ (_v26_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))),
    ((_v6_newRows (_v24_indexEmbedding _v26_oldPosition)) = (_v2_oldRows _v26_oldPosition))) : Prop))))) =>
    _v27_checkedAtDeclarationType) ((fun (_v31_expectedProof : (PSigma (fun (_v28_indexEmbedding :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_oldSteps))) => (And ((∀ (_v29_oldPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_newSteps)
    (_v28_indexEmbedding _v29_oldPosition)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps) _v29_oldPosition))) : Prop) ((∀ (_v30_oldPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))),
    ((_v6_newRows (_v28_indexEmbedding _v30_oldPosition)) = (_v2_oldRows _v30_oldPosition))) : Prop))))) => _v31_expectedProof)
    (PSigma.mk (fun (_v32_oldPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))) => ((PSigma.fst _v14_secondExtension) ((PSigma.fst
    _v10_firstExtension) _v32_oldPosition))) (And.intro (fun (_v33_oldPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))) => (_v23_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_newSteps)
    ((PSigma.fst _v14_secondExtension) ((PSigma.fst _v10_firstExtension) _v33_oldPosition)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_middleSteps)
    ((PSigma.fst _v10_firstExtension) _v33_oldPosition)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps) _v33_oldPosition) ((And.left (PSigma.snd
    _v14_secondExtension)) ((PSigma.fst _v10_firstExtension) _v33_oldPosition)) ((And.left (PSigma.snd _v10_firstExtension))
    _v33_oldPosition))) (fun (_v34_oldPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oldSteps))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v4_middleRows ((PSigma.fst
    _v10_firstExtension) _v34_oldPosition)) (fun (_v35_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v6_newRows ((PSigma.fst
    _v14_secondExtension) ((PSigma.fst _v10_firstExtension) _v34_oldPosition))) _v35_pointTransport)) ((And.right (PSigma.snd
    _v14_secondExtension)) ((PSigma.fst _v10_firstExtension) _v34_oldPosition)) (_v2_oldRows _v34_oldPosition) ((And.right
    (PSigma.snd _v10_firstExtension)) _v34_oldPosition)))))))) (fun (_v36_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v37_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v38_naturalC : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v39_leftEquality : (_v36_naturalA =
    _v37_naturalB)) => (fun (_v40_rightEquality : (_v37_naturalB = _v38_naturalC)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v37_naturalB (fun (_v41_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v36_naturalA
    _v41_rewriteNatural)) _v39_leftEquality _v38_naturalC _v40_rightEquality)))))))

def sealStrideRound (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_newSteps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_newRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps))) (_v8_extension : (PSigma (fun (_v5_embedding :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And ((∀ (_v6_ordinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps) (_v5_embedding _v6_ordinal)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v6_ordinal))) : Prop) ((∀ (_v7_old : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((_v4_newRows (_v5_embedding _v7_old)) = (_v2_rows
    _v7_old))) : Prop))))) (_v10_valid : ((∀ (_v9_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v3_newSteps _v4_newRows
    _v9_position)) : Prop)) (_v11_after : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps))) : (EndedRound _v1_steps _v2_rows (_v4_newRows
    _v11_after)) :=
  ((fun (_v12_record : (EndedRound _v1_steps _v2_rows (_v4_newRows _v11_after))) => _v12_record) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps) (PSigma.mk (PSigma.fst (PSigma.snd
    (appendAtKnownLastPosition _v3_newSteps _v4_newRows _v10_valid (fun (_v13_request : Unit) => (_v4_newRows _v11_after))
    (appendedCropUsesItsExactEarlierRecipeRow _v3_newSteps _v4_newRows (_v4_newRows _v11_after) (And.intro (And.left (_v10_valid
    _v11_after)) (And.intro (And.left (And.right (_v10_valid _v11_after))) (And.intro (And.left (And.right (And.right (_v10_valid
    _v11_after)))) (And.left (And.right (And.right (And.right (_v10_valid _v11_after)))))))) _v11_after
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (_v4_newRows _v11_after)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (PSigma.snd (_v4_newRows _v11_after))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd (_v4_newRows _v11_after)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v4_newRows _v11_after))))))))))
    (PSigma.mk (recipeExtensionsComposeWithExactOldOrdinalsAndRowReads _v1_steps _v2_rows _v3_newSteps _v4_newRows
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps) (PSigma.fst (PSigma.snd (appendAtKnownLastPosition
    _v3_newSteps _v4_newRows _v10_valid (fun (_v14_request : Unit) => (_v4_newRows _v11_after))
    (appendedCropUsesItsExactEarlierRecipeRow _v3_newSteps _v4_newRows (_v4_newRows _v11_after) (And.intro (And.left (_v10_valid
    _v11_after)) (And.intro (And.left (And.right (_v10_valid _v11_after))) (And.intro (And.left (And.right (And.right (_v10_valid
    _v11_after)))) (And.left (And.right (And.right (And.right (_v10_valid _v11_after)))))))) _v11_after
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (_v4_newRows _v11_after)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (PSigma.snd (_v4_newRows _v11_after))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd (_v4_newRows _v11_after)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v4_newRows _v11_after))))))))))
    _v8_extension (PSigma.fst (PSigma.snd (PSigma.snd (appendAtKnownLastPosition _v3_newSteps _v4_newRows _v10_valid (fun
    (_v15_request : Unit) => (_v4_newRows _v11_after)) (appendedCropUsesItsExactEarlierRecipeRow _v3_newSteps _v4_newRows
    (_v4_newRows _v11_after) (And.intro (And.left (_v10_valid _v11_after)) (And.intro (And.left (And.right (_v10_valid
    _v11_after))) (And.intro (And.left (And.right (And.right (_v10_valid _v11_after)))) (And.left (And.right (And.right (And.right
    (_v10_valid _v11_after)))))))) _v11_after (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (_v4_newRows
    _v11_after))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (PSigma.snd (_v4_newRows _v11_after))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd (_v4_newRows _v11_after)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v4_newRows _v11_after))))))))))))
    (And.intro (And.left (PSigma.snd (PSigma.snd (PSigma.snd (appendAtKnownLastPosition _v3_newSteps _v4_newRows _v10_valid (fun
    (_v16_request : Unit) => (_v4_newRows _v11_after)) (appendedCropUsesItsExactEarlierRecipeRow _v3_newSteps _v4_newRows
    (_v4_newRows _v11_after) (And.intro (And.left (_v10_valid _v11_after)) (And.intro (And.left (And.right (_v10_valid
    _v11_after))) (And.intro (And.left (And.right (And.right (_v10_valid _v11_after)))) (And.left (And.right (And.right (And.right
    (_v10_valid _v11_after)))))))) _v11_after (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (_v4_newRows
    _v11_after))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (PSigma.snd (_v4_newRows _v11_after))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd (_v4_newRows _v11_after)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v4_newRows _v11_after))))))))))))
    (And.intro (oldRecipeFitsExtension _v1_steps _v2_rows _v3_newSteps _v4_newRows _v8_extension) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps)) (fun (_v17_changed :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps)))) => (((PSigma.fst (PSigma.snd
    (appendAtKnownLastPosition _v3_newSteps _v4_newRows _v10_valid (fun (_v18_request : Unit) => (_v4_newRows _v11_after))
    (appendedCropUsesItsExactEarlierRecipeRow _v3_newSteps _v4_newRows (_v4_newRows _v11_after) (And.intro (And.left (_v10_valid
    _v11_after)) (And.intro (And.left (And.right (_v10_valid _v11_after))) (And.intro (And.left (And.right (And.right (_v10_valid
    _v11_after)))) (And.left (And.right (And.right (And.right (_v10_valid _v11_after)))))))) _v11_after
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (_v4_newRows _v11_after)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (PSigma.snd (_v4_newRows _v11_after))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd (_v4_newRows _v11_after)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v4_newRows _v11_after))))))))))
    _v17_changed) = (_v4_newRows _v11_after))) (And.right (PSigma.snd (PSigma.snd (PSigma.snd (appendAtKnownLastPosition
    _v3_newSteps _v4_newRows _v10_valid (fun (_v19_request : Unit) => (_v4_newRows _v11_after))
    (appendedCropUsesItsExactEarlierRecipeRow _v3_newSteps _v4_newRows (_v4_newRows _v11_after) (And.intro (And.left (_v10_valid
    _v11_after)) (And.intro (And.left (And.right (_v10_valid _v11_after))) (And.intro (And.left (And.right (And.right (_v10_valid
    _v11_after)))) (And.left (And.right (And.right (And.right (_v10_valid _v11_after)))))))) _v11_after
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (_v4_newRows _v11_after)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst (PSigma.snd (_v4_newRows _v11_after))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd (_v4_newRows _v11_after)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v4_newRows _v11_after))))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps)) (appendingAtTheEndUsesThePublishedFinalPosition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_newSteps)))))))))

def finishStrideRound (_v1_seed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rounds :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) (_v5_positiveSeed :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_seed)) (_v6_prefix : (DoublingPathPrefix _v1_seed _v2_rounds
    _v3_steps _v4_rows)) (_v7_increased : (DiagonalIncrease _v3_steps _v4_rows
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition _v3_steps) _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_seed _v1_seed) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_rounds))) : (PSigma (fun (_v8_extendedSteps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v9_extendedRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v8_extendedSteps))) => (And (DoublingPathPrefix _v1_seed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_rounds) _v8_extendedSteps _v9_extendedRows) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v3_steps _v8_extendedSteps) ((∀ (_v10_old :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))), ((∀
    (_v11_new : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_extendedSteps))), ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v10_old) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v8_extendedSteps) _v11_new)) → ((_v4_rows _v10_old) = (_v9_extendedRows _v11_new))) : Prop)) : Prop)) : Prop))))))) :=
  (publishStrideRound _v1_seed _v2_rounds _v3_steps _v4_rows _v5_positiveSeed _v6_prefix _v7_increased (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((PSigma.fst (PSigma.snd
    _v7_increased))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (PSigma.fst _v7_increased))) (fun (_v12_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (EndedRound _v3_steps _v4_rows
    _v12_changed)) (sealStrideRound _v3_steps _v4_rows (PSigma.fst _v7_increased) (PSigma.fst (PSigma.snd _v7_increased))
    (PSigma.fst (PSigma.snd (PSigma.snd _v7_increased))) (And.left (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v7_increased)))))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (PSigma.fst _v7_increased))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v7_increased)))) (And.left (And.right
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v7_increased))))))))

abbrev AxisAdvance (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_bonus :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v9_newSteps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v10_newRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_newSteps))) => (PSigma (fun (_v14_embedding : (PSigma (fun
    (_v11_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And ((∀ (_v12_ordinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_newSteps) (_v11_embedding _v12_ordinal)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v12_ordinal))) : Prop) ((∀ (_v13_old : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((_v10_newRows (_v11_embedding _v13_old)) = (_v2_rows
    _v13_old))) : Prop))))) => (PSigma (fun (_v15_latest :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((∀ (_v16_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v9_newSteps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v9_newSteps _v10_newRows
    _v16_position)) : Prop) (And ((_v10_newRows
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v9_newSteps)) = _v15_latest) (And ((PSigma.fst _v15_latest) = _v3_side) (And ((PSigma.fst (PSigma.snd _v15_latest)) =
    _v4_width) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_gain _v8_bonus)
    _v5_numerator) (PSigma.snd (PSigma.snd (PSigma.snd _v15_latest)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_gain (PSigma.fst (PSigma.snd (PSigma.snd _v15_latest))))
    _v6_denominator))))))))))))))

abbrev DiagonalFrontier (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_source :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v4_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_middle : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v7_virtual : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (PSigma (fun (_v10_advance : (∀ (_v8_following : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v9_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_following _v6_middle)), (AxisAdvance _v1_steps _v2_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_middle _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_middle _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_following _v5_stride)) (PSigma.fst (PSigma.snd (PSigma.snd _v7_virtual))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v7_virtual))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v8_following))))) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    (PSigma.snd (PSigma.snd _v7_virtual)))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd
    (PSigma.snd (PSigma.snd _v7_virtual)))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_rows _v3_source)))) (PSigma.fst
    (PSigma.snd (PSigma.snd (_v2_rows _v3_source))))) (PSigma.fst (PSigma.snd (PSigma.snd (_v2_rows _v3_source))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd
    (PSigma.snd _v7_virtual))) (PSigma.snd (PSigma.snd (PSigma.snd _v7_virtual)))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v7_virtual))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v7_virtual))) (PSigma.fst (PSigma.snd
    (PSigma.snd _v7_virtual)))) (PSigma.fst (PSigma.snd (PSigma.snd _v7_virtual)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd
    (PSigma.snd (_v2_rows _v3_source)))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v3_source))))) (PSigma.snd (PSigma.snd
    (PSigma.snd (_v2_rows _v3_source)))))))))))))

theorem crossScaledBoundsComposeAtThePositiveIntermediateScale (_v1_firstScale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_intermediateScale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_lastScale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_firstDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_intermediateNumerator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_intermediateDenominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_lastNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_lastDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_firstCrossBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v4_firstNumerator) _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    _v6_intermediateNumerator) _v5_firstDenominator))) (_v11_secondCrossBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v6_intermediateNumerator) _v9_lastDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v8_lastNumerator) _v7_intermediateDenominator))) (_v12_intermediatePositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v6_intermediateNumerator)
    _v7_intermediateDenominator))) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    _v4_firstNumerator) _v9_lastDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v8_lastNumerator) _v5_firstDenominator)) :=
  ((fun (_v16_symmetryOfNat : (∀ (_v13_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v14_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v15_equality : (_v13_naturalA = _v14_naturalB)), (_v14_naturalB =
    _v13_naturalA))))) => ((fun (_v22_transitivityOfNat : (∀ (_v17_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    (∀ (_v18_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v19_naturalC :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v20_leftEquality : (_v17_naturalA = _v18_naturalB)), (∀
    (_v21_rightEquality : (_v18_naturalB = _v19_naturalC)), (_v17_naturalA = _v19_naturalC))))))) => ((fun (_v28_congruenceOnNat :
    (∀ (_v23_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v24_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v26_operation : (∀ (_v25_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)), (∀ (_v27_equality :
    (_v23_naturalA = _v24_naturalB)), ((_v26_operation _v23_naturalA) = (_v26_operation _v24_naturalB))))))) => ((fun
    (_v29_checkedAtDeclarationType : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    _v4_firstNumerator) _v9_lastDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v8_lastNumerator) _v5_firstDenominator))) =>
    _v29_checkedAtDeclarationType) (rdpc.MatrixMultiplicationExponent.FiniteData.nat_positive_left_scale_reflects_order
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v6_intermediateNumerator) _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v4_firstNumerator) _v9_lastDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    _v8_lastNumerator) _v5_firstDenominator) _v12_intermediatePositive (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v6_intermediateNumerator) _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v8_lastNumerator) _v7_intermediateDenominator)) (fun (_v30_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v6_intermediateNumerator) _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v4_firstNumerator) _v9_lastDenominator))
    _v30_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v4_firstNumerator) _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    _v6_intermediateNumerator) _v9_lastDenominator)) (fun (_v31_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v31_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    _v6_intermediateNumerator) _v5_firstDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v8_lastNumerator) _v7_intermediateDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v4_firstNumerator) _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    _v6_intermediateNumerator) _v5_firstDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v6_intermediateNumerator) _v9_lastDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v8_lastNumerator) _v7_intermediateDenominator) _v10_firstCrossBound _v11_secondCrossBound)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v6_intermediateNumerator)
    _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v4_firstNumerator) _v9_lastDenominator))
    (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v4_firstNumerator) _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    _v6_intermediateNumerator) _v9_lastDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v6_intermediateNumerator)
    _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v4_firstNumerator) _v9_lastDenominator))
    (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v4_firstNumerator) _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    _v6_intermediateNumerator) _v9_lastDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v9_lastDenominator))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v4_firstNumerator) _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v6_intermediateNumerator) _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v9_lastDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v4_firstNumerator) _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    _v6_intermediateNumerator) _v9_lastDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v7_intermediateDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v6_intermediateNumerator) _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v9_lastDenominator))) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v4_firstNumerator) _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v7_intermediateDenominator)) (fun (_v32_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v32_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    _v6_intermediateNumerator) _v9_lastDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    _v2_intermediateScale _v4_firstNumerator _v7_intermediateDenominator)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    _v6_intermediateNumerator) _v9_lastDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)) (fun
    (_v33_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v7_intermediateDenominator)) _v33_arithmeticArgument))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_lastScale _v6_intermediateNumerator _v9_lastDenominator)))
    (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v9_lastDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v9_lastDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v9_lastDenominator))) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v9_lastDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v9_lastDenominator)))) (fun (_v34_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v34_arithmeticArgument)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v4_firstNumerator
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v9_lastDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v9_lastDenominator))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v9_lastDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))) (fun
    (_v35_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v35_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v9_lastDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))) (fun
    (_v36_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v36_arithmeticArgument)) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v9_lastDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v3_lastScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))
    (_v16_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v3_lastScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v9_lastDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v9_lastDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    _v7_intermediateDenominator _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v9_lastDenominator))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v3_lastScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))
    (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v3_lastScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v7_intermediateDenominator) (fun (_v37_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v37_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v7_intermediateDenominator _v3_lastScale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_lastScale _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))) (fun
    (_v38_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v38_arithmeticArgument)) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    _v3_lastScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))) (_v16_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    _v3_lastScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v4_firstNumerator _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    _v3_lastScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    _v4_firstNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v3_lastScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v4_firstNumerator) (fun (_v39_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v39_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v4_firstNumerator _v3_lastScale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_lastScale _v4_firstNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))))))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))) (fun
    (_v40_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v40_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))
    (fun (_v41_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v41_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v9_lastDenominator)) (fun (_v42_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    _v42_arithmeticArgument)) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v6_intermediateNumerator) _v9_lastDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator))
    (_v16_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v6_intermediateNumerator) _v9_lastDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v7_intermediateDenominator _v6_intermediateNumerator
    _v9_lastDenominator)) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v6_intermediateNumerator) _v9_lastDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v7_intermediateDenominator) _v9_lastDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v6_intermediateNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator) (fun
    (_v43_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v43_arithmeticArgument _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v7_intermediateDenominator _v6_intermediateNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v6_intermediateNumerator _v7_intermediateDenominator
    _v9_lastDenominator)))))))) (_v16_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v6_intermediateNumerator) _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v4_firstNumerator) _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v9_lastDenominator))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v6_intermediateNumerator) _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v4_firstNumerator) _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator))))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v6_intermediateNumerator)
    _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v4_firstNumerator) _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v6_intermediateNumerator)
    _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v4_firstNumerator) _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    _v4_firstNumerator) _v9_lastDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v7_intermediateDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v6_intermediateNumerator) _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v7_intermediateDenominator)) (fun (_v44_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v44_arithmeticArgument (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v4_firstNumerator) _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_intermediateScale _v6_intermediateNumerator
    _v7_intermediateDenominator)) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v4_firstNumerator) _v9_lastDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator)) (fun (_v45_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator))
    _v45_arithmeticArgument)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_lastScale _v4_firstNumerator
    _v9_lastDenominator))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v7_intermediateDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator))) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator)))) (fun (_v46_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v46_arithmeticArgument))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v6_intermediateNumerator _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator)))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v9_lastDenominator))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v9_lastDenominator))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))) (fun (_v47_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v47_arithmeticArgument)) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))) (fun (_v48_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v48_arithmeticArgument)) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v3_lastScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    _v9_lastDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))) (_v16_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v3_lastScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    _v9_lastDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator _v9_lastDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v7_intermediateDenominator
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))
    (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v3_lastScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    _v9_lastDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    _v9_lastDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v3_lastScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v7_intermediateDenominator) (fun (_v49_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v49_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v7_intermediateDenominator _v3_lastScale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_lastScale _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))) (fun (_v50_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v50_arithmeticArgument)) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v3_lastScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))) (_v16_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v3_lastScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v6_intermediateNumerator _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v3_lastScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    _v6_intermediateNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v3_lastScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v6_intermediateNumerator) (fun (_v51_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v51_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v6_intermediateNumerator _v3_lastScale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v3_lastScale _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))))))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))) (fun
    (_v52_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v52_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator))) (fun
    (_v53_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v53_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v9_lastDenominator)) (fun (_v54_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v54_arithmeticArgument)) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v4_firstNumerator) _v9_lastDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator))
    (_v16_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v4_firstNumerator) _v9_lastDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v7_intermediateDenominator _v4_firstNumerator _v9_lastDenominator))
    (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v4_firstNumerator) _v9_lastDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v7_intermediateDenominator) _v9_lastDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v9_lastDenominator)) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v4_firstNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    _v7_intermediateDenominator) (fun (_v55_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v55_arithmeticArgument _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v7_intermediateDenominator _v4_firstNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v4_firstNumerator _v7_intermediateDenominator
    _v9_lastDenominator))))))) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))) (fun
    (_v56_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v56_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))
    (fun (_v57_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_lastScale _v57_arithmeticArgument)) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v4_firstNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))
    (_v16_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v4_firstNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    _v9_lastDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v9_lastDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    _v6_intermediateNumerator _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    _v9_lastDenominator))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v4_firstNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator
    _v6_intermediateNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))
    (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v4_firstNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_firstNumerator _v6_intermediateNumerator) (fun (_v58_arithmeticArgument
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v58_arithmeticArgument (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v6_intermediateNumerator _v4_firstNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v4_firstNumerator _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v9_lastDenominator)))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v6_intermediateNumerator)
    _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v8_lastNumerator) _v5_firstDenominator))
    (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v6_intermediateNumerator) _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v8_lastNumerator) _v7_intermediateDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v6_intermediateNumerator)
    _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v8_lastNumerator) _v5_firstDenominator))
    (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v6_intermediateNumerator) _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v8_lastNumerator) _v7_intermediateDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v8_lastNumerator))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    _v6_intermediateNumerator) _v5_firstDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v8_lastNumerator) _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v5_firstDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v6_intermediateNumerator) _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v8_lastNumerator) _v7_intermediateDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v5_firstDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v8_lastNumerator) _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v5_firstDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v6_intermediateNumerator) _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v5_firstDenominator)) (fun (_v59_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v59_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v8_lastNumerator) _v7_intermediateDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_firstScale
    _v6_intermediateNumerator _v5_firstDenominator)) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v8_lastNumerator) _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator)) (fun (_v60_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v5_firstDenominator)) _v60_arithmeticArgument))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_intermediateScale _v8_lastNumerator _v7_intermediateDenominator)))
    (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v5_firstDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v5_firstDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))) (fun
    (_v61_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v61_arithmeticArgument))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v6_intermediateNumerator _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator)))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator))))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))) (fun
    (_v62_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v62_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))) (fun
    (_v63_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v63_arithmeticArgument)) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    _v2_intermediateScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (_v16_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator _v2_intermediateScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator
    _v7_intermediateDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v5_firstDenominator
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator _v2_intermediateScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator
    _v7_intermediateDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v2_intermediateScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v5_firstDenominator) (fun (_v64_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v64_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v5_firstDenominator _v2_intermediateScale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_intermediateScale _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))) (fun
    (_v65_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v65_arithmeticArgument)) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v2_intermediateScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))) (_v16_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v2_intermediateScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v6_intermediateNumerator _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator)))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v2_intermediateScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v6_intermediateNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))))
    (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v2_intermediateScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v6_intermediateNumerator) (fun
    (_v66_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v66_arithmeticArgument (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v6_intermediateNumerator _v2_intermediateScale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_intermediateScale _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))))))) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))))
    (fun (_v67_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v67_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (fun (_v68_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v68_arithmeticArgument)) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v5_firstDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (_v16_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v5_firstDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator
    _v7_intermediateDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    _v6_intermediateNumerator _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator
    _v7_intermediateDenominator))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    _v6_intermediateNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v6_intermediateNumerator) (fun
    (_v69_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v69_arithmeticArgument (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    _v6_intermediateNumerator _v5_firstDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v5_firstDenominator
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator
    _v7_intermediateDenominator))))))) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator))))
    (fun (_v70_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v70_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator)))
    (fun (_v71_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v71_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v7_intermediateDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator)) (fun
    (_v72_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v72_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator) (fun (_v73_arithmeticArgument
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v73_arithmeticArgument)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v8_lastNumerator
    _v7_intermediateDenominator))))))) (_v16_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v6_intermediateNumerator) _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v8_lastNumerator) _v5_firstDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v8_lastNumerator))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v6_intermediateNumerator) _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v8_lastNumerator) _v5_firstDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator))))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v6_intermediateNumerator)
    _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v8_lastNumerator) _v5_firstDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v6_intermediateNumerator)
    _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v8_lastNumerator) _v5_firstDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    _v8_lastNumerator) _v5_firstDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v7_intermediateDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v6_intermediateNumerator) _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v7_intermediateDenominator)) (fun (_v74_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v74_arithmeticArgument (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v8_lastNumerator) _v5_firstDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_intermediateScale _v6_intermediateNumerator
    _v7_intermediateDenominator)) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v8_lastNumerator) _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator)) (fun (_v75_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator))
    _v75_arithmeticArgument)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_firstScale _v8_lastNumerator
    _v5_firstDenominator))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v7_intermediateDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator))) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v7_intermediateDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator)))) (fun (_v76_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v76_arithmeticArgument))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v6_intermediateNumerator _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator)))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v8_lastNumerator))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v8_lastNumerator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v8_lastNumerator))))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v8_lastNumerator))))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))) (fun (_v77_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v77_arithmeticArgument)) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))) (fun (_v78_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v78_arithmeticArgument)) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v1_firstScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator
    _v5_firstDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))) (_v16_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v1_firstScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator
    _v5_firstDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v7_intermediateDenominator
    _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))
    (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v1_firstScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator
    _v5_firstDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstScale _v7_intermediateDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator
    _v5_firstDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v1_firstScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v7_intermediateDenominator) (fun (_v79_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v79_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v7_intermediateDenominator _v1_firstScale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_firstScale _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))) (fun (_v80_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v80_arithmeticArgument)) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v1_firstScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))) (_v16_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v1_firstScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v6_intermediateNumerator _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v1_firstScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    _v6_intermediateNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v1_firstScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v6_intermediateNumerator) (fun (_v81_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v81_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v6_intermediateNumerator _v1_firstScale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_firstScale _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))))) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v1_firstScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))) (_v16_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    _v1_firstScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_intermediateScale _v1_firstScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))))
    (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale _v1_firstScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    _v2_intermediateScale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v1_firstScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v2_intermediateScale) (fun (_v82_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v82_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_intermediateScale _v1_firstScale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_firstScale _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))))))
    (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v8_lastNumerator)))) (fun (_v83_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale
    _v83_arithmeticArgument)) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v8_lastNumerator))) (fun
    (_v84_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v84_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_lastNumerator _v5_firstDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v8_lastNumerator)) (fun (_v85_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v85_arithmeticArgument)) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_lastNumerator _v5_firstDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    _v8_lastNumerator) (fun (_v86_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v86_arithmeticArgument))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v8_lastNumerator _v5_firstDenominator)))))) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v8_lastNumerator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator)))) (fun
    (_v87_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v87_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v8_lastNumerator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator))) (fun
    (_v88_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v88_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v8_lastNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v8_lastNumerator)) (fun (_v89_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v89_arithmeticArgument)) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v8_lastNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v5_firstDenominator) _v8_lastNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator))
    (_v16_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v5_firstDenominator) _v8_lastNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v8_lastNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v7_intermediateDenominator _v5_firstDenominator _v8_lastNumerator))
    (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v5_firstDenominator) _v8_lastNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v7_intermediateDenominator) _v8_lastNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v8_lastNumerator)) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v5_firstDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    _v7_intermediateDenominator) (fun (_v90_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v90_arithmeticArgument _v8_lastNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v7_intermediateDenominator _v5_firstDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v5_firstDenominator _v7_intermediateDenominator
    _v8_lastNumerator))))))) (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator)))) (fun
    (_v91_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_firstScale _v91_arithmeticArgument)) (_v28_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator)))
    (fun (_v92_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_intermediateScale _v92_arithmeticArgument)) (_v22_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    _v5_firstDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator)))
    (_v16_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator _v5_firstDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    _v8_lastNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v8_lastNumerator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    _v6_intermediateNumerator _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    _v8_lastNumerator))) (_v22_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator
    _v6_intermediateNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator _v8_lastNumerator)))
    (_v28_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_intermediateNumerator _v5_firstDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_firstDenominator _v6_intermediateNumerator) (fun
    (_v93_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v93_arithmeticArgument (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_intermediateDenominator _v8_lastNumerator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    _v6_intermediateNumerator _v5_firstDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v5_firstDenominator
    _v6_intermediateNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_intermediateDenominator
    _v8_lastNumerator)))))))))))))) (fun (_v94_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v95_naturalB
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v97_operation : (∀ (_v96_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v98_equality :
    (_v94_naturalA = _v95_naturalB)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v94_naturalA (fun
    (_v99_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((_v97_operation _v94_naturalA) = (_v97_operation
    _v99_rewriteNatural))) rfl _v95_naturalB _v98_equality))))))) (fun (_v100_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v101_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v102_naturalC : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v103_leftEquality : (_v100_naturalA =
    _v101_naturalB)) => (fun (_v104_rightEquality : (_v101_naturalB = _v102_naturalC)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v101_naturalB (fun (_v105_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v100_naturalA
    _v105_rewriteNatural)) _v103_leftEquality _v102_naturalC _v104_rightEquality)))))))) (fun (_v106_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v107_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v108_equality : (_v106_naturalA = _v107_naturalB)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v106_naturalA (fun (_v109_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v109_rewriteNatural _v106_naturalA)) rfl _v107_naturalB _v108_equality)))))

theorem cubingAProductCubesItsTwoFactors (_v1_leftFactor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rightFactor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v2_rightFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v1_leftFactor) _v1_leftFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v2_rightFactor) _v2_rightFactor))) :=
  ((fun (_v6_symmetryOfNat : (∀ (_v3_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v4_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v5_equality : (_v3_naturalA = _v4_naturalB)), (_v4_naturalB =
    _v3_naturalA))))) => ((fun (_v12_transitivityOfNat : (∀ (_v7_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v8_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v9_naturalC :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v10_leftEquality : (_v7_naturalA = _v8_naturalB)), (∀
    (_v11_rightEquality : (_v8_naturalB = _v9_naturalC)), (_v7_naturalA = _v9_naturalC))))))) => ((fun (_v18_congruenceOnNat : (∀
    (_v13_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v14_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v16_operation : (∀ (_v15_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)), (∀ (_v17_equality :
    (_v13_naturalA = _v14_naturalB)), ((_v16_operation _v13_naturalA) = (_v16_operation _v14_naturalB))))))) => ((fun
    (_v19_checkedAtDeclarationType : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v2_rightFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v1_leftFactor) _v1_leftFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v2_rightFactor) _v2_rightFactor)))) => _v19_checkedAtDeclarationType) (_v12_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v1_leftFactor) _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor) _v2_rightFactor)) (_v12_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))))) (_v12_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor))))) (_v18_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))) (fun
    (_v20_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v20_arithmeticArgument (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_leftFactor _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))) (_v12_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (_v18_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)))) (fun (_v21_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v21_arithmeticArgument)) (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (_v18_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))) (fun
    (_v22_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v22_arithmeticArgument))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_leftFactor _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))))))) (_v12_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor))))) (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)))) (fun (_v23_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v23_arithmeticArgument)) (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)))) (_v6_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_rightFactor _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor)))) (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v1_leftFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor)))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v1_leftFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor) (fun (_v24_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v24_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_rightFactor _v1_leftFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_leftFactor _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor)))))) (_v18_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))) (fun (_v25_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v25_arithmeticArgument)) (_v18_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor))) (fun (_v26_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v26_arithmeticArgument)) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v2_rightFactor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)) (fun (_v27_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v27_arithmeticArgument)) (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v1_leftFactor) _v2_rightFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)) (_v6_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v1_leftFactor) _v2_rightFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_rightFactor _v1_leftFactor _v2_rightFactor))
    (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v1_leftFactor) _v2_rightFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor) _v2_rightFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor)) (_v18_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor) (fun
    (_v28_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v28_arithmeticArgument _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_rightFactor _v1_leftFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_leftFactor _v2_rightFactor _v2_rightFactor)))))))
    (_v18_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))) (fun (_v29_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v29_arithmeticArgument)) (_v18_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor))) (fun (_v30_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v30_arithmeticArgument)) (_v12_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))) (_v6_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_rightFactor _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))) (_v12_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v2_rightFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v1_leftFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v2_rightFactor) (fun (_v31_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v31_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_rightFactor _v1_leftFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_leftFactor _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))))))) (_v6_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v1_leftFactor) _v1_leftFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v2_rightFactor) _v2_rightFactor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))))) (_v12_transitivityOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v1_leftFactor) _v1_leftFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v2_rightFactor) _v2_rightFactor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v1_leftFactor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor))))) (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v1_leftFactor) _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor) _v2_rightFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v1_leftFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v2_rightFactor) _v2_rightFactor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor _v1_leftFactor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v1_leftFactor) _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v1_leftFactor)) (fun (_v32_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v32_arithmeticArgument
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    _v2_rightFactor) _v2_rightFactor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_leftFactor _v1_leftFactor
    _v1_leftFactor)) (_v18_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor) _v2_rightFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor)) (fun (_v33_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v1_leftFactor)) _v33_arithmeticArgument))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v2_rightFactor _v2_rightFactor _v2_rightFactor)))
    (_v12_transitivityOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v1_leftFactor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    _v1_leftFactor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v1_leftFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor))) (_v18_congruenceOnNat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v1_leftFactor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor _v2_rightFactor)))) (fun
    (_v34_arithmeticArgument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_leftFactor _v34_arithmeticArgument))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_leftFactor _v1_leftFactor
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_rightFactor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_rightFactor _v2_rightFactor)))))))))) (fun (_v35_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v36_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v38_operation : (∀ (_v37_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v39_equality :
    (_v35_naturalA = _v36_naturalB)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v35_naturalA (fun
    (_v40_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((_v38_operation _v35_naturalA) = (_v38_operation
    _v40_rewriteNatural))) rfl _v36_naturalB _v39_equality))))))) (fun (_v41_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v42_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v43_naturalC : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v44_leftEquality : (_v41_naturalA =
    _v42_naturalB)) => (fun (_v45_rightEquality : (_v42_naturalB = _v43_naturalC)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v42_naturalB (fun (_v46_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v41_naturalA
    _v46_rewriteNatural)) _v44_leftEquality _v43_naturalC _v45_rightEquality)))))))) (fun (_v47_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v48_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v49_equality : (_v47_naturalA = _v48_naturalB)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v47_naturalA (fun (_v50_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v50_rewriteNatural _v47_naturalA)) rfl _v48_naturalB _v49_equality)))))

theorem raiseRateToCube (_v1_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_lower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_oldNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_oldDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_newNumerator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_newDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_rate : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator) _v6_newDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower
    _v5_newNumerator) _v4_oldDenominator))) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v1_upper)
    _v1_upper) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_oldNumerator _v3_oldNumerator) _v3_oldNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_newDenominator _v6_newDenominator) _v6_newDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v2_lower)
    _v2_lower) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_newNumerator _v5_newNumerator) _v5_newNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldDenominator _v4_oldDenominator) _v4_oldDenominator))) :=
  (boundRewritten (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v1_upper)
    _v1_upper) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_oldNumerator _v3_oldNumerator) _v3_oldNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_newDenominator _v6_newDenominator) _v6_newDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v2_lower)
    _v2_lower) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_newNumerator _v5_newNumerator) _v5_newNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldDenominator _v4_oldDenominator) _v4_oldDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper
    _v3_oldNumerator) _v6_newDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator) _v6_newDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper
    _v3_oldNumerator) _v6_newDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) _v4_oldDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower
    _v5_newNumerator) _v4_oldDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) _v4_oldDenominator)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator) _v6_newDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper
    _v3_oldNumerator) _v6_newDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator) _v6_newDenominator)) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v8_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper
    _v3_oldNumerator) _v6_newDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator) _v6_newDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper
    _v3_oldNumerator) _v6_newDenominator)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v1_upper) _v1_upper)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator
    _v3_oldNumerator) _v3_oldNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_newDenominator _v6_newDenominator) _v6_newDenominator)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper
    _v3_oldNumerator) _v6_newDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator) _v6_newDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper
    _v3_oldNumerator) _v6_newDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_newDenominator
    _v6_newDenominator) _v6_newDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v1_upper) _v1_upper)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator
    _v3_oldNumerator) _v3_oldNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_newDenominator _v6_newDenominator) _v6_newDenominator))
    (cubingAProductCubesItsTwoFactors (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator)
    _v6_newDenominator) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator)) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_newDenominator
    _v6_newDenominator) _v6_newDenominator)) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_newDenominator
    _v6_newDenominator) _v6_newDenominator)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v1_upper)
    _v1_upper) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_oldNumerator _v3_oldNumerator) _v3_oldNumerator)) (cubingAProductCubesItsTwoFactors _v1_upper _v3_oldNumerator))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) _v4_oldDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower
    _v5_newNumerator) _v4_oldDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) _v4_oldDenominator)) (fun (_v10_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower
    _v5_newNumerator) _v4_oldDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) _v4_oldDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower
    _v5_newNumerator) _v4_oldDenominator)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v2_lower) _v2_lower)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newNumerator
    _v5_newNumerator) _v5_newNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldDenominator _v4_oldDenominator) _v4_oldDenominator)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower
    _v5_newNumerator) _v4_oldDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) _v4_oldDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower
    _v5_newNumerator) _v4_oldDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldDenominator
    _v4_oldDenominator) _v4_oldDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v2_lower) _v2_lower)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newNumerator
    _v5_newNumerator) _v5_newNumerator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldDenominator _v4_oldDenominator) _v4_oldDenominator))
    (cubingAProductCubesItsTwoFactors (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator)
    _v4_oldDenominator) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator)) (fun (_v11_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldDenominator
    _v4_oldDenominator) _v4_oldDenominator)) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_oldDenominator
    _v4_oldDenominator) _v4_oldDenominator)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v2_lower)
    _v2_lower) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_newNumerator _v5_newNumerator) _v5_newNumerator)) (cubingAProductCubesItsTwoFactors _v2_lower _v5_newNumerator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper
    _v3_oldNumerator) _v6_newDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator) _v6_newDenominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) _v4_oldDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower
    _v5_newNumerator) _v4_oldDenominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator) _v6_newDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower
    _v5_newNumerator) _v4_oldDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper
    _v3_oldNumerator) _v6_newDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) _v4_oldDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper
    _v3_oldNumerator) _v6_newDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) _v4_oldDenominator) _v7_rate _v7_rate)
    _v7_rate))

theorem weakenCertifiedGain (_v1_upper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_lower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_oldNumerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_oldDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_newNumerator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_newDenominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_targetUpper : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_targetLower :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_positiveLower : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_lower))
    (_v10_positiveOldDenominator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v4_oldDenominator)) (_v11_rate : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper
    _v3_oldNumerator) _v6_newDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) _v4_oldDenominator))) (_v12_comparison :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_targetUpper
    _v2_lower) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v8_targetLower))) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_targetUpper _v3_oldNumerator) _v6_newDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_targetLower
    _v5_newNumerator) _v4_oldDenominator)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_targetLower _v4_oldDenominator)) (fun (_v13_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_targetUpper
    _v3_oldNumerator) _v6_newDenominator) _v13_changed)) (compareThroughRate (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_targetUpper _v3_oldNumerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_targetLower _v4_oldDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper _v3_oldNumerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v4_oldDenominator) _v5_newNumerator _v6_newDenominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_lower (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_oldDenominator _v9_positiveLower _v10_positiveOldDenominator)
    (multiplyRateBounds _v7_targetUpper _v8_targetLower _v1_upper _v2_lower _v3_oldNumerator _v4_oldDenominator _v3_oldNumerator
    _v4_oldDenominator _v12_comparison (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_oldNumerator _v4_oldDenominator))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) _v4_oldDenominator) (fun (_v14_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_upper
    _v3_oldNumerator) _v6_newDenominator) _v14_changed)) _v11_rate (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_newNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v4_oldDenominator)) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower
    _v5_newNumerator) _v4_oldDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newNumerator _v2_lower) _v4_oldDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower
    _v4_oldDenominator)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) (fun (_v15_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_lower _v5_newNumerator) _v4_oldDenominator) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_changed _v4_oldDenominator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newNumerator _v2_lower)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_lower _v5_newNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v5_newNumerator _v2_lower _v4_oldDenominator))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_targetLower
    _v5_newNumerator) _v4_oldDenominator) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_targetLower
    _v5_newNumerator) _v4_oldDenominator) (fun (_v16_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_targetLower _v5_newNumerator) _v4_oldDenominator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_targetLower _v4_oldDenominator)) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_targetLower _v5_newNumerator) _v4_oldDenominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newNumerator
    _v8_targetLower) _v4_oldDenominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_targetLower _v4_oldDenominator)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_targetLower
    _v5_newNumerator) (fun (_v17_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_targetLower
    _v5_newNumerator) _v4_oldDenominator) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v17_changed _v4_oldDenominator)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_newNumerator _v8_targetLower)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v8_targetLower _v5_newNumerator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v5_newNumerator _v8_targetLower _v4_oldDenominator))))

def finishDiagonalFrontier (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_source :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v4_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_middle : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_prefix : (DiagonalFrontier _v1_steps _v2_rows _v3_source
    _v4_index _v5_stride _v6_middle)) (_v8_advanceData : (AxisAdvance _v1_steps _v2_rows
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_middle _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_middle _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_stride)) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst
    _v7_prefix)))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) : (DiagonalIncrease _v1_steps _v2_rows _v3_source _v4_index
    _v6_middle _v5_stride) :=
  ((fun (_v9_record : (DiagonalIncrease _v1_steps _v2_rows _v3_source _v4_index _v6_middle _v5_stride)) => _v9_record) (PSigma.mk
    (PSigma.fst _v8_advanceData) (PSigma.mk (PSigma.fst (PSigma.snd _v8_advanceData)) (PSigma.mk (PSigma.fst (PSigma.snd
    (PSigma.snd _v8_advanceData))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v8_advanceData)))) (And.intro
    (And.left (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_advanceData))))) (And.intro (And.left (And.right (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.snd _v8_advanceData)))))) (And.intro (And.left (And.right (And.right (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.snd _v8_advanceData))))))) (And.intro (chainEqualities (PSigma.fst (PSigma.snd (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd _v8_advanceData)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_middle _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_middle _v5_stride) (And.left (And.right (And.right (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v8_advanceData)))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_stride) (fun
    (_v10_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_middle _v5_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v5_stride)) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_middle _v5_stride) _v10_changed))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.zero_mul _v5_stride)))
    (crossScaledBoundsComposeAtThePositiveIntermediateScale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_rows _v3_source)))) (PSigma.fst (PSigma.snd (PSigma.snd (_v2_rows _v3_source))))) (PSigma.fst (PSigma.snd
    (PSigma.snd (_v2_rows _v3_source))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v3_source)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (_v2_rows _v3_source))))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v3_source)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.fst _v7_prefix)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))) (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.fst _v7_prefix))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v8_advanceData))))))) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v8_advanceData)))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd _v8_advanceData)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd _v8_advanceData))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v8_advanceData)))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v8_advanceData)))))))) (And.right (And.right (PSigma.snd (PSigma.snd _v7_prefix)))) (weakenCertifiedGain
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.fst _v7_prefix)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))) (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.fst _v7_prefix))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v8_advanceData))))))) (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v8_advanceData)))))))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd _v8_advanceData)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd _v8_advanceData))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v8_advanceData)))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v8_advanceData)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_middle))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_middle))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))) (And.left (And.right (PSigma.snd (PSigma.snd _v7_prefix)))) (And.left
    (And.right (PSigma.snd (PSigma.snd _v7_prefix))))) (And.left (And.right (PSigma.snd (PSigma.snd _v7_prefix)))))
    (raiseRateToCube (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))
    (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v8_advanceData))))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v8_advanceData))))))) (And.right (And.right
    (And.right (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v8_advanceData))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))))) (fun (_v11_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_middle))))) _v11_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_middle)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_middle))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.fst _v7_prefix)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))) (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.fst _v7_prefix)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.fst _v7_prefix)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))) (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.fst _v7_prefix))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v6_middle)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))
    (And.left (PSigma.snd (PSigma.snd _v7_prefix))) (And.left (PSigma.snd (PSigma.snd _v7_prefix)))) (And.left (PSigma.snd
    (PSigma.snd _v7_prefix))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd
    (PSigma.snd (PSigma.snd (PSigma.fst _v7_prefix)))) (And.left (And.right (PSigma.snd (PSigma.snd _v7_prefix)))) (And.left
    (And.right (PSigma.snd (PSigma.snd _v7_prefix))))) (And.left (And.right (PSigma.snd (PSigma.snd _v7_prefix))))))))))))))))

def closeDiagonalFrontier (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_source :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v4_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_middle : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_prefix : (DiagonalFrontier _v1_steps _v2_rows _v3_source
    _v4_index _v5_stride _v6_middle)) : (DiagonalIncrease _v1_steps _v2_rows _v3_source _v4_index _v6_middle _v5_stride) :=
  (finishDiagonalFrontier _v1_steps _v2_rows _v3_source _v4_index _v5_stride _v6_middle _v7_prefix ((PSigma.fst (PSigma.snd
    _v7_prefix)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    _v6_middle)))

abbrev PendingAxisFusion (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_source :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v4_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_target : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v7_middle : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v8_distance :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v9_prefix : (DiagonalFrontier _v1_steps _v2_rows
    _v3_source _v4_index _v5_stride _v7_middle)) => (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_middle
    _v8_distance) = _v6_target) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_distance)
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v8_distance _v7_middle)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_middle
    _v8_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_middle
    _v8_distance)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_middle _v8_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_middle
    _v8_distance))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_middle)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_middle)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_middle)
    _v8_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_middle) _v8_distance))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_middle) _v8_distance))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v8_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v8_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_middle))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v8_distance)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_middle)
    _v8_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v8_distance)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_middle)
    _v8_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v8_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_middle)
    _v8_distance))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    _v8_distance)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_middle)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_middle)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_middle))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v7_middle)))))))))))))))

theorem aRecordedRowWithTwoKnownSidesKeepsItsExactRate (_v1_actualRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) (_v2_firstSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_secondSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_firstCoordinate : ((PSigma.fst _v1_actualRow) = _v2_firstSide)) (_v5_secondCoordinate : ((PSigma.fst (PSigma.snd
    _v1_actualRow)) = _v3_secondSide)) : (_v1_actualRow = ((fun (_v6_expectedProof :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v6_expectedProof) (PSigma.mk
    _v2_firstSide (PSigma.mk _v3_secondSide (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd _v1_actualRow))) (PSigma.snd
    (PSigma.snd (PSigma.snd _v1_actualRow)))))))) :=
  ((fun (_v8_checkedAtDeclarationType : (_v1_actualRow = ((fun (_v7_expectedProof :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v7_expectedProof) (PSigma.mk
    _v2_firstSide (PSigma.mk _v3_secondSide (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd _v1_actualRow))) (PSigma.snd
    (PSigma.snd (PSigma.snd _v1_actualRow))))))))) => _v8_checkedAtDeclarationType) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v9_expectedProof :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v9_expectedProof) (PSigma.mk
    (PSigma.fst _v1_actualRow) (PSigma.mk _v3_secondSide (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd _v1_actualRow)))
    (PSigma.snd (PSigma.snd (PSigma.snd _v1_actualRow))))))) (fun (_v10_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v1_actualRow
    _v10_pointTransport)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    ((fun (_v11_expectedProof : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v11_expectedProof) (PSigma.mk (PSigma.fst _v1_actualRow) (PSigma.mk (PSigma.fst (PSigma.snd _v1_actualRow)) (PSigma.mk
    (PSigma.fst (PSigma.snd (PSigma.snd _v1_actualRow))) (PSigma.snd (PSigma.snd (PSigma.snd _v1_actualRow))))))) (fun
    (_v12_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v1_actualRow
    _v12_pointTransport)) rfl ((fun (_v13_expectedProof :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v13_expectedProof) (PSigma.mk
    (PSigma.fst _v1_actualRow) (PSigma.mk _v3_secondSide (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd _v1_actualRow)))
    (PSigma.snd (PSigma.snd (PSigma.snd _v1_actualRow))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (PSigma.fst (PSigma.snd _v1_actualRow)) (fun (_v14_pointTransport : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v15_expectedProof :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v15_expectedProof) (PSigma.mk
    (PSigma.fst _v1_actualRow) (PSigma.mk (PSigma.fst (PSigma.snd _v1_actualRow)) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd
    _v1_actualRow))) (PSigma.snd (PSigma.snd (PSigma.snd _v1_actualRow))))))) ((fun (_v16_expectedProof :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v16_expectedProof) (PSigma.mk
    (PSigma.fst _v1_actualRow) (PSigma.mk _v14_pointTransport (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd _v1_actualRow)))
    (PSigma.snd (PSigma.snd (PSigma.snd _v1_actualRow))))))))) rfl _v3_secondSide _v5_secondCoordinate)) ((fun (_v17_expectedProof
    : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v17_expectedProof)
    (PSigma.mk _v2_firstSide (PSigma.mk _v3_secondSide (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd _v1_actualRow))) (PSigma.snd
    (PSigma.snd (PSigma.snd _v1_actualRow))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst
    _v1_actualRow) (fun (_v18_pointTransport : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v19_expectedProof :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v19_expectedProof) (PSigma.mk
    (PSigma.fst _v1_actualRow) (PSigma.mk _v3_secondSide (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd _v1_actualRow)))
    (PSigma.snd (PSigma.snd (PSigma.snd _v1_actualRow))))))) ((fun (_v20_expectedProof :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v20_expectedProof) (PSigma.mk
    _v18_pointTransport (PSigma.mk _v3_secondSide (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd _v1_actualRow))) (PSigma.snd
    (PSigma.snd (PSigma.snd _v1_actualRow))))))))) rfl _v2_firstSide _v4_firstCoordinate)))

opaque aCertifiedRecipeRowCanBeAppendedAtTheFinalPosition (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v4_oldValid : ((∀ (_v3_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps _v2_rows
    _v3_position)) : Prop)) (_v5_row :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) (_v6_validAtTheNewPosition :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v5_row)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) : (PSigma (fun (_v7_newSteps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v8_newRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_newSteps))) => (PSigma (fun (_v12_embedding : (PSigma (fun
    (_v9_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And ((∀ (_v10_ordinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_newSteps) (_v9_embedding _v10_ordinal)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v10_ordinal))) : Prop) ((∀ (_v11_old : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((_v8_newRows (_v9_embedding _v11_old)) = (_v2_rows
    _v11_old))) : Prop))))) => (PSigma (fun (_v13_latest :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((∀ (_v14_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_newSteps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v7_newSteps _v8_newRows
    _v14_position)) : Prop) (And ((_v8_newRows
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v7_newSteps)) = _v13_latest) (_v13_latest = _v5_row))))))))))) :=
  ((fun (_v15_result : (WrittenRow _v1_steps _v2_rows _v5_row)) => ((fun (_v24_record : (PSigma (fun (_v16_newSteps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v17_newRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_newSteps))) => (PSigma (fun (_v21_embedding : (PSigma (fun
    (_v18_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And ((∀ (_v19_ordinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_newSteps) (_v18_embedding _v19_ordinal)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v19_ordinal))) : Prop) ((∀ (_v20_old : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((_v17_newRows (_v18_embedding _v20_old)) = (_v2_rows
    _v20_old))) : Prop))))) => (PSigma (fun (_v22_latest :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((∀ (_v23_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_newSteps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v16_newSteps _v17_newRows
    _v23_position)) : Prop) (And ((_v17_newRows
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v16_newSteps)) = _v22_latest) (_v22_latest = _v5_row)))))))))))) => _v24_record) (PSigma.mk (PSigma.fst _v15_result)
    (PSigma.mk (PSigma.fst (PSigma.snd _v15_result)) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd _v15_result))) (PSigma.mk
    _v5_row (And.intro (And.left (PSigma.snd (PSigma.snd (PSigma.snd _v15_result)))) (And.intro (And.right (PSigma.snd (PSigma.snd
    (PSigma.snd _v15_result)))) rfl)))))))) (appendAtKnownLastPosition _v1_steps _v2_rows _v4_oldValid (fun (_v25_request : Unit)
    => _v5_row) _v6_validAtTheNewPosition))

theorem appendedSymmetryUsesItsExactEarlierRecipeRow (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_newRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) (_v4_positiveFields : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v3_newRow)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v3_newRow))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v3_newRow))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v3_newRow)))))))) (_v5_source :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v6_firstCoordinate : ((PSigma.fst _v3_newRow) = (PSigma.fst (PSigma.snd (_v2_rows _v5_source))))) (_v7_secondCoordinate :
    ((PSigma.fst (PSigma.snd _v3_newRow)) = (PSigma.fst (_v2_rows _v5_source)))) (_v8_rateBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v3_newRow))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v5_source)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd (_v2_rows _v5_source)))) (PSigma.snd
    (PSigma.snd (PSigma.snd _v3_newRow)))))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) :=
  ((fun (_v12_symmetryOfNat : (∀ (_v9_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v10_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v11_equality : (_v9_naturalA = _v10_naturalB)), (_v10_naturalB =
    _v9_naturalA))))) => ((fun (_v18_congruenceOnNat : (∀ (_v13_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v14_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v16_operation : (∀ (_v15_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)), (∀ (_v17_equality :
    (_v13_naturalA = _v14_naturalB)), ((_v16_operation _v13_naturalA) = (_v16_operation _v14_naturalB))))))) => ((fun
    (_v19_checkedAtDeclarationType :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => _v19_checkedAtDeclarationType) ((fun
    (_v20_expectedProof : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => _v20_expectedProof) (And.intro (And.left (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v21_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v21_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v21_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v21_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v21_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v22_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v22_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))) (And.intro (And.left (And.right
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v23_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v23_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v23_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v23_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v23_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v24_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v24_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))))) (And.intro (And.left (And.right
    (And.right (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow
    (fun (_v25_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v25_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v25_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v25_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v25_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v26_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v26_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))))) (And.intro (And.right (And.right
    (And.right (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow
    (fun (_v27_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v27_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v27_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v27_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v27_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v28_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v28_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))))) (@Or.inr (Or
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))) (Or (Exists (fun (_v29_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v29_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v29_earlier)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v29_earlier))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v29_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v29_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v30_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v30_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v30_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v30_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v30_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v30_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v31_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v31_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v32_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v32_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier))) (And (Exists (fun
    (_v33_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v33_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier))) _v33_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v33_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier))))))))))))))))) (Exists
    (fun (_v34_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v34_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))))))))))))) (@Or.inr (Exists (fun (_v35_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v35_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v36_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v36_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v37_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v37_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v38_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v38_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier))) (And (Exists (fun
    (_v39_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v39_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier))) _v39_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v39_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier))))))))))))))))) (Exists
    (fun (_v40_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v40_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))))) (@Or.inl (Exists (fun (_v41_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v41_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v41_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v41_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v41_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v41_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v42_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v42_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v43_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v43_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier))) (And (Exists (fun
    (_v44_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v44_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier))) _v44_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v44_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier))))))))))))))))) (Exists
    (fun (_v45_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v45_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v45_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v45_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v45_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v45_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))))))))))) (Exists.intro
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) (fun
    (_v46_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))) _v46_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v5_source)) (fun (_v47_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v47_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) _v5_source) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v5_source) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (fun (_v48_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v48_arithmeticArgument)) (_v12_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v5_source)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v12_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) (theNewRecipeOrdinalIsExactlyTheLengthOfTheOldRecipe (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps)))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v49_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst _v49_pointTransport) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v50_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst _v3_newRow) = (PSigma.fst (PSigma.snd _v50_pointTransport)))) _v6_firstCoordinate
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (fun (_v51_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v51_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)))) rfl (_v2_rows _v5_source)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v5_source)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v52_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v52_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v53_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (PSigma.snd _v53_pointTransport)) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v54_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst (PSigma.snd _v3_newRow)) = (PSigma.fst _v54_pointTransport))) _v7_secondCoordinate
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (fun (_v55_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v55_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)))) rfl (_v2_rows _v5_source)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v5_source)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v56_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v56_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v57_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v57_pointTransport))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v57_pointTransport)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v58_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v3_newRow))) (PSigma.snd (PSigma.snd (PSigma.snd _v58_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v58_pointTransport))) (PSigma.snd
    (PSigma.snd (PSigma.snd _v3_newRow)))))) _v8_rateBound
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (fun (_v59_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v59_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)))) rfl (_v2_rows _v5_source)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v5_source)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v60_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v60_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))))))))))))))))) (fun (_v61_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v62_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v64_operation : (∀ (_v63_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v65_equality : (_v61_naturalA = _v62_naturalB)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v61_naturalA (fun (_v66_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((_v64_operation _v61_naturalA) = (_v64_operation _v66_rewriteNatural)))
    rfl _v62_naturalB _v65_equality))))))) (fun (_v67_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v68_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v69_equality : (_v67_naturalA = _v68_naturalB))
    => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v67_naturalA (fun (_v70_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v70_rewriteNatural
    _v67_naturalA)) rfl _v68_naturalB _v69_equality)))))

opaque appendTheSwappedRowWithItsUnchangedExactRate (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v4_valid : ((∀ (_v3_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps _v2_rows
    _v3_position)) : Prop)) (_v5_source : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v6_firstSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_secondSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_oldRow : (@Eq (PSigma (fun (_v10_first :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))) (_v2_rows _v5_source)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator))))) : (PSigma (fun (_v12_newSteps
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v13_newRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_newSteps))) => (PSigma (fun (_v17_embedding : (PSigma (fun
    (_v14_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And ((∀ (_v15_ordinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_newSteps) (_v14_embedding _v15_ordinal)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v15_ordinal))) : Prop) ((∀ (_v16_old : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((_v13_newRows (_v14_embedding _v16_old)) = (_v2_rows
    _v16_old))) : Prop))))) => (PSigma (fun (_v18_latest :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((∀ (_v19_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_newSteps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v12_newSteps _v13_newRows
    _v19_position)) : Prop) (And ((_v13_newRows
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v12_newSteps)) = _v18_latest) (_v18_latest = ((fun (_v20_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v20_record) (PSigma.mk
    _v7_secondSide (PSigma.mk _v6_firstSide (PSigma.mk _v8_numerator _v9_denominator))))))))))))))) :=
  (aCertifiedRecipeRowCanBeAppendedAtTheFinalPosition _v1_steps _v2_rows _v4_valid ((fun (_v21_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v21_typedRecipeRow)
    (PSigma.mk _v7_secondSide (PSigma.mk _v6_firstSide (PSigma.mk _v8_numerator _v9_denominator))))
    (appendedSymmetryUsesItsExactEarlierRecipeRow _v1_steps _v2_rows ((fun (_v22_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v22_typedRecipeRow)
    (PSigma.mk _v7_secondSide (PSigma.mk _v6_firstSide (PSigma.mk _v8_numerator _v9_denominator)))) (And.intro (And.left
    (And.right (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows
    _v5_source) (fun (_v23_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v23_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v23_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v23_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v23_pointTransport))))))))
    (And.intro (And.left (_v4_valid _v5_source)) (And.intro (And.left (And.right (_v4_valid _v5_source))) (And.intro (And.left
    (And.right (And.right (_v4_valid _v5_source)))) (And.left (And.right (And.right (And.right (_v4_valid _v5_source)))))))) ((fun
    (_v24_typedRecipeRow : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v24_typedRecipeRow) (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator))))
    _v11_oldRow))) (And.intro (And.left (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v25_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v25_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v25_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v25_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v25_pointTransport))))))))
    (And.intro (And.left (_v4_valid _v5_source)) (And.intro (And.left (And.right (_v4_valid _v5_source))) (And.intro (And.left
    (And.right (And.right (_v4_valid _v5_source)))) (And.left (And.right (And.right (And.right (_v4_valid _v5_source)))))))) ((fun
    (_v26_typedRecipeRow : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v26_typedRecipeRow) (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator))))
    _v11_oldRow)) (And.intro (And.left (And.right (And.right (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v27_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v27_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v27_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v27_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v27_pointTransport))))))))
    (And.intro (And.left (_v4_valid _v5_source)) (And.intro (And.left (And.right (_v4_valid _v5_source))) (And.intro (And.left
    (And.right (And.right (_v4_valid _v5_source)))) (And.left (And.right (And.right (And.right (_v4_valid _v5_source)))))))) ((fun
    (_v28_typedRecipeRow : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v28_typedRecipeRow) (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator))))
    _v11_oldRow)))) (And.right (And.right (And.right (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v29_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v29_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v29_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v29_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v29_pointTransport))))))))
    (And.intro (And.left (_v4_valid _v5_source)) (And.intro (And.left (And.right (_v4_valid _v5_source))) (And.intro (And.left
    (And.right (And.right (_v4_valid _v5_source)))) (And.left (And.right (And.right (And.right (_v4_valid _v5_source)))))))) ((fun
    (_v30_typedRecipeRow : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v30_typedRecipeRow) (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator))))
    _v11_oldRow))))))) _v5_source (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v31_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v31_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator)))) (fun (_v32_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (_v7_secondSide = (PSigma.fst
    (PSigma.snd _v32_pointTransport)))) rfl (_v2_rows _v5_source) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v33_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v33_pointTransport (_v2_rows
    _v5_source))) rfl ((fun (_v34_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v34_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator)))) _v11_oldRow)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v35_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v35_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator)))) (fun (_v36_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (_v6_firstSide = (PSigma.fst
    _v36_pointTransport))) rfl (_v2_rows _v5_source) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v37_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v37_pointTransport (_v2_rows
    _v5_source))) rfl ((fun (_v38_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v38_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator)))) _v11_oldRow)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v39_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v39_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator)))) (fun (_v40_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((fun (_v41_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v41_typedRecipeRow)
    (PSigma.mk _v7_secondSide (PSigma.mk _v6_firstSide (PSigma.mk _v8_numerator _v9_denominator))))))) (PSigma.snd (PSigma.snd
    (PSigma.snd _v40_pointTransport)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    _v40_pointTransport))) (PSigma.snd (PSigma.snd (PSigma.snd ((fun (_v42_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v42_typedRecipeRow)
    (PSigma.mk _v7_secondSide (PSigma.mk _v6_firstSide (PSigma.mk _v8_numerator _v9_denominator))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_numerator
    _v9_denominator)) (_v2_rows _v5_source) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v43_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v43_pointTransport (_v2_rows
    _v5_source))) rfl ((fun (_v44_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v44_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator)))) _v11_oldRow))))

theorem adjacentJumpsFitInterval (_v1_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_distance :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_following : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_stride : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_positiveDistance :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_distance)) (_v6_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_distance _v1_index)) (_v7_withinFollowing :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_following (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index
    _v2_distance))) (_v8_positiveStride : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_stride)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following) _v4_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v4_stride))) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following) _v4_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v4_stride)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v4_stride) (fun (_v9_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following) _v4_stride)) _v9_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following) _v4_stride)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following) _v4_stride) _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following) _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v2_distance _v3_following) _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_stride (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following) _v4_stride)) _v8_positiveStride) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following)) _v4_stride) (fun (_v10_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v10_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v4_stride)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v4_stride (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index))
    (fun (_v11_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following)) _v11_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v2_distance _v2_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_following) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v2_distance) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index)
    _v1_index) (fun (_v12_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_following)
    _v12_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v3_following
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v3_following (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_index _v2_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index) _v7_withinFollowing (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v1_index) (fun
    (_v13_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance) _v13_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_index _v1_index _v2_distance _v1_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_index) _v6_within)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index) (fun (_v14_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v14_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v1_index) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v1_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_two
    _v1_index))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_distance
    _v1_index _v5_positiveDistance _v6_within)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    (fun (_v15_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index) _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v2_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following) _v4_stride) _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following) _v4_stride)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v4_stride))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v4_stride))) (fun (_v16_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_changed (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v4_stride))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v4_stride) (positiveWidthsAreTheirSuccessorOfPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following) _v4_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v4_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following) _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following) _v4_stride))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following) _v4_stride))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following) _v4_stride) _v4_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v4_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following) _v4_stride)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following) _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v4_stride (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following) _v4_stride)) _v8_positiveStride) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following)) _v4_stride) (fun (_v17_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v17_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index) _v2_distance) _v4_stride)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) _v4_stride (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index))
    (fun (_v18_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following)) _v18_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v2_distance _v2_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_following) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v2_distance) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index)
    _v1_index) (fun (_v19_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_following)
    _v19_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v3_following
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v3_following (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_index _v2_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index) _v7_withinFollowing (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v1_index) (fun
    (_v20_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v2_distance) _v20_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v1_index _v1_index _v2_distance _v1_index
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v1_index) _v6_within)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index) (fun (_v21_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v21_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v1_index) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_index (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_index _v1_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_two
    _v1_index))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_distance
    _v1_index _v5_positiveDistance _v6_within)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    (fun (_v22_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index) _v1_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.succ_mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)
    _v2_distance) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v2_distance
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance
    _v3_following) _v4_stride) _v4_stride) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_distance _v3_following) _v4_stride))))))))

theorem appendedTriplingUsesItsExactEarlierRecipeRow (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_newRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) (_v4_positiveFields : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v3_newRow)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v3_newRow))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v3_newRow))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v3_newRow)))))))) (_v5_source :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))
    (_v6_firstCoordinate : ((PSigma.fst _v3_newRow) = (PSigma.fst (_v2_rows _v5_source)))) (_v7_secondCoordinate :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd _v3_newRow))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (_v2_rows _v5_source)))) (PSigma.fst _v3_newRow)))) (_v8_rateBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v3_newRow))) (PSigma.snd (PSigma.snd (PSigma.snd (_v2_rows _v5_source)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (_v2_rows _v5_source))))) (PSigma.snd (PSigma.snd (PSigma.snd _v3_newRow)))))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) :=
  ((fun (_v12_symmetryOfNat : (∀ (_v9_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v10_naturalB :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v11_equality : (_v9_naturalA = _v10_naturalB)), (_v10_naturalB =
    _v9_naturalA))))) => ((fun (_v18_congruenceOnNat : (∀ (_v13_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v14_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v16_operation : (∀ (_v15_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)), (∀ (_v17_equality :
    (_v13_naturalA = _v14_naturalB)), ((_v16_operation _v13_naturalA) = (_v16_operation _v14_naturalB))))))) => ((fun
    (_v19_checkedAtDeclarationType :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => _v19_checkedAtDeclarationType) ((fun
    (_v20_expectedProof : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => _v20_expectedProof) (And.intro (And.left (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v21_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v21_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v21_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v21_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v21_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v22_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v22_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))) (And.intro (And.left (And.right
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v23_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v23_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v23_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v23_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v23_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v24_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v24_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))))) (And.intro (And.left (And.right
    (And.right (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow
    (fun (_v25_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v25_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v25_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v25_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v25_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v26_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v26_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))))) (And.intro (And.right (And.right
    (And.right (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow
    (fun (_v27_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v27_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v27_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v27_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v27_pointTransport))))))))
    _v4_positiveFields (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v28_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v28_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))))) (@Or.inr (Or
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))) (Or (Exists (fun (_v29_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v29_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v29_earlier)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v29_earlier))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v29_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v29_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v30_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v30_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v30_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v30_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v30_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v30_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v31_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v31_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v32_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v32_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier))) (And (Exists (fun
    (_v33_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v33_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier))) _v33_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v33_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v32_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v31_earlier))))))))))))))))) (Exists
    (fun (_v34_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v34_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v34_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))))))))))))) (@Or.inr (Exists (fun (_v35_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v35_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v35_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v36_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v36_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v36_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v37_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v37_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v38_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v38_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier))) (And (Exists (fun
    (_v39_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v39_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier))) _v39_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v39_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v38_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v37_earlier))))))))))))))))) (Exists
    (fun (_v40_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v40_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v40_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))))) (@Or.inr (Exists (fun (_v41_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v41_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v41_earlier)))) (And ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v41_earlier)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v41_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v41_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Or (Exists (fun (_v42_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v42_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v43_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v43_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier))) (And (Exists (fun
    (_v44_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v44_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier))) _v44_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v44_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v43_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v42_earlier))))))))))))))))) (Exists
    (fun (_v45_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v45_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v45_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v45_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v45_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v45_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))))))))))) (@Or.inr (Exists (fun (_v46_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v46_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (Exists (fun (_v47_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v47_rightEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v46_earlier))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v47_rightEarlier))) (And (Exists (fun
    (_v48_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v48_radius)
    (And ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v46_earlier))) _v48_radius))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v47_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) _v48_radius))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v46_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v47_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v46_earlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v47_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v47_rightEarlier)))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v46_earlier))))))))))))))))) (Exists
    (fun (_v49_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    _v49_earlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) (And ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v49_earlier))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v49_earlier)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v49_earlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v49_earlier))))) (PSigma.snd
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))))))))))) (Exists.intro
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) (fun
    (_v50_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))) _v50_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v5_source)) (fun (_v51_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v51_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) _v5_source) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))) (_v18_congruenceOnNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v5_source) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (fun (_v52_arithmeticArgument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v52_arithmeticArgument)) (_v12_symmetryOfNat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v5_source)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.enlargingOneColumnAtTheEndPreservesExistingOrdinals
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v12_symmetryOfNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps) (theNewRecipeOrdinalIsExactlyTheLengthOfTheOldRecipe (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps)))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v53_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst _v53_pointTransport) = (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v54_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((PSigma.fst _v3_newRow) = (PSigma.fst _v54_pointTransport))) _v6_firstCoordinate
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (fun (_v55_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v55_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)))) rfl (_v2_rows _v5_source)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v5_source)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v56_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v56_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v57_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd _v57_pointTransport))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))))) (PSigma.fst _v57_pointTransport))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source)
    (fun (_v58_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd _v3_newRow))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd _v58_pointTransport))) (PSigma.fst _v3_newRow)))) _v7_secondCoordinate
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (fun (_v59_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v59_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)))) rfl (_v2_rows _v5_source)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v5_source)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v60_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v60_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v3_newRow (fun
    (_v61_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v61_pointTransport))) (PSigma.snd (PSigma.snd (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)))))) (PSigma.snd (PSigma.snd (PSigma.snd
    _v61_pointTransport)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v62_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v3_newRow))) (PSigma.snd (PSigma.snd (PSigma.snd _v62_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd _v62_pointTransport)))) (PSigma.snd (PSigma.snd (PSigma.snd _v3_newRow)))))) _v8_rateBound
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)) (fun (_v63_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v63_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.retainAColumnOrdinalInOneLargerFiniteRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v5_source)))) rfl (_v2_rows _v5_source)
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationPreservesEachOfTheOriginalRowEntries
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow _v5_source)))
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (fun (_v64_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v64_pointTransport
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorRingData.appendRow
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))))) rfl _v3_newRow
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.augmentationAtItsLastCoordinateReadsTheRightHandSide
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps) _v2_rows _v3_newRow)))))))))))))))))) (fun (_v65_naturalA :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v66_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v68_operation : (∀ (_v67_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v69_equality : (_v65_naturalA = _v66_naturalB)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v65_naturalA (fun (_v70_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((_v68_operation _v65_naturalA) = (_v68_operation _v70_rewriteNatural)))
    rfl _v66_naturalB _v69_equality))))))) (fun (_v71_naturalA : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v72_naturalB : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v73_equality : (_v71_naturalA = _v72_naturalB))
    => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v71_naturalA (fun (_v74_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v74_rewriteNatural
    _v71_naturalA)) rfl _v72_naturalB _v73_equality)))))

opaque appendTheTripledRowWithItsExactNewRate (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v4_valid : ((∀ (_v3_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps _v2_rows
    _v3_position)) : Prop)) (_v5_source : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v6_firstSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_secondSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_oldRow : (@Eq (PSigma (fun (_v10_first :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.TensorCalculus.Pair
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))) (_v2_rows _v5_source)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator))))) (_v12_newSecondSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_triplingEquation :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_newSecondSide) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v7_secondSide) _v6_firstSide))) (_v14_newSidePositive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v12_newSecondSide)) : (PSigma (fun (_v15_newSteps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v16_newRows : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_newSteps))) => (PSigma (fun (_v20_embedding : (PSigma (fun
    (_v17_embedding : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_newSteps)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) => (And ((∀ (_v18_ordinal : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_newSteps) (_v17_embedding _v18_ordinal)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps)
    _v18_ordinal))) : Prop) ((∀ (_v19_old : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))), ((_v16_newRows (_v17_embedding _v19_old)) = (_v2_rows
    _v19_old))) : Prop))))) => (PSigma (fun (_v21_latest :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And ((∀ (_v22_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_newSteps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v15_newSteps _v16_newRows
    _v22_position)) : Prop) (And ((_v16_newRows
    (rdpc.MatrixMultiplicationExponent.FieldTransport.PolynomialSpecialization.MinorExistence.lastCoordinateOfTheAugmentedRow
    _v15_newSteps)) = _v21_latest) (_v21_latest = ((fun (_v23_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v23_record) (PSigma.mk
    _v6_firstSide (PSigma.mk _v12_newSecondSide (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_numerator)
    _v9_denominator))))))))))))))) :=
  (aCertifiedRecipeRowCanBeAppendedAtTheFinalPosition _v1_steps _v2_rows _v4_valid ((fun (_v24_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v24_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v12_newSecondSide (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_numerator)
    _v9_denominator)))) (appendedTriplingUsesItsExactEarlierRecipeRow _v1_steps _v2_rows ((fun (_v25_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v25_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v12_newSecondSide (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_numerator)
    _v9_denominator)))) (And.intro (And.left (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v26_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v26_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v26_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v26_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v26_pointTransport))))))))
    (And.intro (And.left (_v4_valid _v5_source)) (And.intro (And.left (And.right (_v4_valid _v5_source))) (And.intro (And.left
    (And.right (And.right (_v4_valid _v5_source)))) (And.left (And.right (And.right (And.right (_v4_valid _v5_source)))))))) ((fun
    (_v27_typedRecipeRow : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v27_typedRecipeRow) (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator))))
    _v11_oldRow)) (And.intro _v14_newSidePositive (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (And.left (And.right (And.right (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v28_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v28_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v28_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v28_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v28_pointTransport))))))))
    (And.intro (And.left (_v4_valid _v5_source)) (And.intro (And.left (And.right (_v4_valid _v5_source))) (And.intro (And.left
    (And.right (And.right (_v4_valid _v5_source)))) (And.left (And.right (And.right (And.right (_v4_valid _v5_source)))))))) ((fun
    (_v29_typedRecipeRow : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v29_typedRecipeRow) (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator))))
    _v11_oldRow))))) (And.right (And.right (And.right (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v30_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v30_pointTransport)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd _v30_pointTransport))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd _v30_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd _v30_pointTransport))))))))
    (And.intro (And.left (_v4_valid _v5_source)) (And.intro (And.left (And.right (_v4_valid _v5_source))) (And.intro (And.left
    (And.right (And.right (_v4_valid _v5_source)))) (And.left (And.right (And.right (And.right (_v4_valid _v5_source)))))))) ((fun
    (_v31_typedRecipeRow : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    _v31_typedRecipeRow) (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator))))
    _v11_oldRow))))))) _v5_source (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v32_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v32_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator)))) (fun (_v33_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (_v6_firstSide = (PSigma.fst
    _v33_pointTransport))) rfl (_v2_rows _v5_source) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v34_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v34_pointTransport (_v2_rows
    _v5_source))) rfl ((fun (_v35_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v35_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator)))) _v11_oldRow)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v36_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v36_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator)))) (fun (_v37_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_newSecondSide) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd _v37_pointTransport))) _v6_firstSide))) _v13_triplingEquation (_v2_rows _v5_source) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v38_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v38_pointTransport (_v2_rows
    _v5_source))) rfl ((fun (_v39_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v39_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator)))) _v11_oldRow)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v40_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v40_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator)))) (fun (_v41_pointTransport :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((fun (_v42_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v42_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v12_newSecondSide (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_numerator)
    _v9_denominator))))))) (PSigma.snd (PSigma.snd (PSigma.snd _v41_pointTransport))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd _v41_pointTransport)))) (PSigma.snd (PSigma.snd (PSigma.snd ((fun (_v43_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v43_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v12_newSecondSide (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_numerator)
    _v9_denominator)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v8_numerator)
    _v9_denominator)) (_v2_rows _v5_source) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v5_source) (fun
    (_v44_pointTransport : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v44_pointTransport (_v2_rows
    _v5_source))) rfl ((fun (_v45_typedRecipeRow :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v45_typedRecipeRow)
    (PSigma.mk _v6_firstSide (PSigma.mk _v7_secondSide (PSigma.mk _v8_numerator _v9_denominator)))) _v11_oldRow))))

def normalizedRow (_v1_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_gain :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_weight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow :=
  (PSigma.mk _v1_side (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_width _v6_index) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_numerator _v8_weight) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_gain _v7_scale)))))

def rowValue (_v1_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v3_index))

abbrev DeferredRowSample (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v11_weight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v13_result : (∀ (_v12_request :
    Unit), (WrittenRow _v1_steps _v2_rows (normalizedRow _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v9_index
    _v10_scale _v11_weight)))) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v11_weight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v7_gain
    _v8_length _v9_index) _v10_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_weight _v8_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain) _v8_length))))))))

abbrev RowSample (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v3_side :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_denominator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v11_weight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v12_result : (WrittenRow
    _v1_steps _v2_rows (normalizedRow _v3_side _v4_width _v5_numerator _v6_denominator _v7_gain _v9_index _v10_scale
    _v11_weight))) => (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v11_weight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v7_gain
    _v8_length _v9_index) _v10_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v11_weight _v8_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_gain) _v8_length))))))))

def findInterpolationDepth (_v1_target : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_fuel :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (∀ (_v3_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v4_positiveScale : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v2_fuel)))), (PSigma (fun (_v5_depth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_depth))))))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_current : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v7_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v8_positiveScale :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v6_current)))), (PSigma (fun (_v9_depth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v9_depth)))))))) (fun (_v10_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_positiveScale :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => ((fun (_v13_record : (PSigma (fun (_v12_depth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v12_depth)))))) => _v13_record) (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v11_positiveScale)))) (fun (_v14_remaining :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v18_recurse : (∀ (_v15_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v16_positiveScale :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_remaining)))), (PSigma (fun (_v17_depth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v17_depth)))))))) => (fun (_v19_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v20_positiveScale :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_remaining))))) => (xmlSumElim% ((fun (_v21_fits :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target _v19_scale)) => ((fun (_v23_record : (PSigma (fun (_v22_depth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v22_depth)))))) => _v23_record) (PSigma.mk
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v19_scale
    (fun (_v24_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v1_target _v24_changed)) _v21_fits (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v25_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v25_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl
    _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v19_scale))))))) ((fun (_v26_tooSmall :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v19_scale _v1_target)) => ((fun (_v28_result : (PSigma (fun (_v27_depth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v27_depth)))))) => ((fun (_v30_record : (PSigma (fun (_v29_depth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v29_depth)))))) => _v30_record) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v28_result)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result))) (fun (_v31_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target _v31_changed)) (PSigma.snd _v28_result)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v28_result)))) (chainEqualities (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v28_result)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v28_result))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v32_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v28_result))) _v32_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result)))) (fun (_v33_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result))) _v33_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v28_result)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result))) (fun (_v34_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale _v34_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v28_result))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v28_result)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v35_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v35_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst _v28_result))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    _v28_result)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (_v18_recurse (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v14_remaining))) (fun (_v36_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target _v36_changed)) _v20_positiveScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_remaining)) (fun (_v37_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v37_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_remaining)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_remaining))) (chainEqualities
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_remaining))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v38_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining)) _v38_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_remaining))) (fun (_v39_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_remaining)) _v39_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining)) (fun (_v40_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v19_scale _v40_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_remaining)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v41_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v41_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_remaining)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v19_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_remaining) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare _v1_target _v19_scale))))))) _v2_fuel)

def interpolationDepth (_v1_target : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_positiveScale : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_scale)) :
    (PSigma (fun (_v4_depth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_target (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v4_depth)))))
    :=
  (findInterpolationDepth _v1_target (rdpc.MatrixMultiplicationExponent.QuantitativeBounds.clog2 _v1_target) _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans _v1_target (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.QuantitativeBounds.clog2
    _v1_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.QuantitativeBounds.clog2
    _v1_target))) (And.left (rdpc.MatrixMultiplicationExponent.QuantitativeBounds.clog2_spec _v1_target)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.QuantitativeBounds.clog2 _v1_target))) (fun (_v5_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v5_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_scale (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.QuantitativeBounds.clog2
    _v1_target))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulLeftMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.QuantitativeBounds.clog2 _v1_target)) _v3_positiveScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.QuantitativeBounds.clog2 _v1_target)) (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.QuantitativeBounds.clog2 _v1_target))))))

theorem leftRowValue (_v1_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rowValue _v1_gain _v2_length
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain
    _v2_length)) :=
  rfl

theorem boundAtLeftBoundary (_v1_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v3_scale)
    _v2_length) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_scale) (fun (_v4_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_scale) _v4_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_scale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v3_scale)
    _v2_length) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) _v3_scale) (fun (_v5_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_scale) _v5_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rowValue _v1_gain _v2_length
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v6_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v3_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v6_changed _v3_scale))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (leftRowValue _v1_gain
    _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain
    _v3_scale) _v2_length) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_scale
    _v2_length)) (fun (_v7_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) _v3_scale) _v7_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_length _v3_scale)) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)
    _v3_scale) _v8_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_gain _v2_length _v3_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_scale
    _v2_length)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_length _v3_scale) (fun (_v9_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_length _v3_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_gain _v9_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_scale _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_length _v3_scale)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v3_scale)
    _v2_length) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v3_scale) _v2_length) (fun (_v10_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v3_scale)
    _v2_length))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_scale _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_gain _v3_scale _v2_length)))))

def writeScaledBoundary (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v4_valid : ((∀ (_v3_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps _v2_rows
    _v3_position)) : Prop)) (_v5_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_gain :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_positiveSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_side))
    (_v11_positiveWidth : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_width))
    (_v12_positiveNumerator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_numerator))
    (_v13_positiveDenominator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v8_denominator)) (_v14_positiveGain : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain))
    (_v15_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v16_weight :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v17_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v18_sourceWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v19_sourceNumerator :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v20_positiveScale : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v15_scale))
    (_v21_positiveWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_weight))
    (_v22_chosen : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) (_v24_read : ((_v2_rows _v22_chosen) = ((fun (_v23_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v23_record) (PSigma.mk
    _v5_side (PSigma.mk _v18_sourceWidth (PSigma.mk _v19_sourceNumerator _v8_denominator)))))) (_v25_widthBound :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v18_sourceWidth (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v6_width _v17_index))) (_v26_rate : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_numerator _v16_weight) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v9_gain _v15_scale)))) : (WrittenRow _v1_steps _v2_rows (normalizedRow _v5_side _v6_width _v7_numerator _v8_denominator
    _v9_gain _v17_index _v15_scale _v16_weight)) :=
  (appendAtKnownLastPosition _v1_steps _v2_rows _v4_valid (fun (_v27_request : Unit) => (normalizedRow _v5_side _v6_width
    _v7_numerator _v8_denominator _v9_gain _v17_index _v15_scale _v16_weight)) (appendedCropUsesItsExactEarlierRecipeRow _v1_steps
    _v2_rows (normalizedRow _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v17_index _v15_scale _v16_weight)
    (And.intro _v10_positiveSide (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_width
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v17_index) _v11_positiveWidth
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v6_width _v17_index)) (And.intro
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_weight _v12_positiveNumerator _v21_positiveWeight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)
    _v13_positiveDenominator (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v15_scale
    _v14_positiveGain _v20_positiveScale))))) _v22_chosen (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v28_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v28_record) (PSigma.mk
    _v5_side (PSigma.mk _v18_sourceWidth (PSigma.mk _v19_sourceNumerator _v8_denominator)))) (fun (_v29_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst _v29_changed) _v5_side))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v5_side) (_v2_rows _v22_chosen) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v22_chosen) (fun
    (_v30_changed : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v30_changed (_v2_rows
    _v22_chosen))) rfl ((fun (_v31_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v31_record) (PSigma.mk
    _v5_side (PSigma.mk _v18_sourceWidth (PSigma.mk _v19_sourceNumerator _v8_denominator)))) _v24_read)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v32_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v32_record) (PSigma.mk
    _v5_side (PSigma.mk _v18_sourceWidth (PSigma.mk _v19_sourceNumerator _v8_denominator)))) (fun (_v33_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (PSigma.fst (PSigma.snd _v33_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v17_index))) _v25_widthBound (_v2_rows _v22_chosen) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v22_chosen) (fun
    (_v34_changed : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v34_changed (_v2_rows
    _v22_chosen))) rfl ((fun (_v35_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v35_record) (PSigma.mk
    _v5_side (PSigma.mk _v18_sourceWidth (PSigma.mk _v19_sourceNumerator _v8_denominator)))) _v24_read)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow ((fun (_v36_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v36_record) (PSigma.mk
    _v5_side (PSigma.mk _v18_sourceWidth (PSigma.mk _v19_sourceNumerator _v8_denominator)))) (fun (_v37_changed :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_numerator _v16_weight) (PSigma.snd (PSigma.snd (PSigma.snd
    _v37_changed)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v37_changed)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    _v15_scale))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_numerator _v16_weight) _v8_denominator) (fun (_v38_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_numerator _v16_weight)
    _v8_denominator) _v38_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_numerator _v16_weight)
    _v8_denominator)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    _v15_scale))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator _v8_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)) (fun (_v39_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_numerator _v16_weight)
    _v8_denominator) _v39_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)) _v8_denominator) (fun (_v40_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_numerator _v16_weight)
    _v8_denominator) _v40_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_numerator _v16_weight) (fun (_v41_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_numerator _v16_weight)
    _v8_denominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_changed _v8_denominator))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v9_gain _v15_scale)) _v26_rate) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator _v8_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    _v15_scale))) (fun (_v42_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v9_gain _v15_scale)) _v8_denominator) _v42_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale) _v8_denominator)) (fun (_v43_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)) _v8_denominator) _v43_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v19_sourceNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v9_gain _v15_scale) _v8_denominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    _v15_scale))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale) _v8_denominator) (fun (_v44_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale) _v8_denominator))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator _v44_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    _v15_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    _v15_scale) _v8_denominator))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator _v8_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator _v8_denominator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)) (fun (_v45_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v45_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator
    _v8_denominator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_sourceNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_denominator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v19_sourceNumerator _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v19_sourceNumerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v19_sourceNumerator _v8_denominator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v15_scale)))) (_v2_rows _v22_chosen) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow (_v2_rows _v22_chosen) (fun
    (_v46_changed : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => (@Eq
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow _v46_changed (_v2_rows
    _v22_chosen))) rfl ((fun (_v47_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v47_record) (PSigma.mk
    _v5_side (PSigma.mk _v18_sourceWidth (PSigma.mk _v19_sourceNumerator _v8_denominator)))) _v24_read))))

def exactLeftSample (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v4_valid : ((∀ (_v3_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps _v2_rows
    _v3_position)) : Prop)) (_v5_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_gain :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_positiveSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_side))
    (_v11_positiveWidth : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_width))
    (_v12_positiveNumerator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_numerator))
    (_v13_positiveDenominator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v8_denominator)) (_v14_positiveGain : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain))
    (_v15_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v16_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v17_positiveScale : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_scale))
    (_v18_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) (_v20_leftBoundary : ((_v2_rows _v18_left) = ((fun (_v19_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v19_record) (PSigma.mk
    _v5_side (PSigma.mk _v6_width (PSigma.mk _v7_numerator _v8_denominator)))))) : (DeferredRowSample _v1_steps _v2_rows _v5_side
    _v6_width _v7_numerator _v8_denominator _v9_gain _v15_length rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v16_scale)
    :=
  ((fun (_v21_record : (DeferredRowSample _v1_steps _v2_rows _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v15_length
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v16_scale)) => _v21_record) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v16_scale) (PSigma.mk (fun (_v22_request : Unit) =>
    (writeScaledBoundary _v1_steps _v2_rows _v4_valid _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v10_positiveSide
    _v11_positiveWidth _v12_positiveNumerator _v13_positiveDenominator _v14_positiveGain _v16_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v16_scale) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v6_width _v7_numerator _v17_positiveScale (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_scale
    _v14_positiveGain _v17_positiveScale) _v18_left _v20_leftBoundary (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rfl))
    (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_scale _v14_positiveGain _v17_positiveScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v9_gain
    _v15_length rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v16_scale)
    _v15_length) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v16_scale) _v15_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain)
    _v15_length)) (boundAtLeftBoundary _v9_gain _v15_length _v16_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain _v16_scale) _v15_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain)
    _v15_length)))))))

theorem rightRowValue (_v1_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rowValue _v1_gain _v2_length _v2_length) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v1_gain) _v2_length) (fun (_v3_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rowValue _v1_gain
    _v2_length _v2_length) _v3_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length)) (fun (_v4_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rowValue _v1_gain
    _v2_length _v2_length) _v4_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v1_gain) _v2_length) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v1_gain) _v2_length) (fun (_v5_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v1_gain) _v2_length))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v1_gain _v2_length)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v1_gain) (fun (_v6_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v1_gain) _v2_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_changed _v2_length))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain) (fun (_v7_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v7_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain))))

theorem boundAtRightBoundary (_v1_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v2_length) _v3_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain) _v3_scale) _v2_length)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v2_length) _v3_scale) (fun (_v4_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v2_length) _v3_scale) _v4_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain _v2_length _v2_length) _v3_scale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain) _v3_scale) _v2_length) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length) _v3_scale) (fun (_v5_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v2_length) _v3_scale) _v5_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rowValue _v1_gain
    _v2_length _v2_length) (fun (_v6_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v1_gain
    _v2_length _v2_length) _v3_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_changed _v3_scale))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length) (rightRowValue _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v3_scale) _v2_length) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_scale _v2_length)) (fun (_v7_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain) _v2_length) _v3_scale) _v7_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_length _v3_scale)) (fun (_v8_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length) _v3_scale) _v8_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain) _v2_length _v3_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_scale _v2_length)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_length _v3_scale) (fun
    (_v9_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_length _v3_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain) _v9_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_scale _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    _v2_length _v3_scale))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain) _v3_scale) _v2_length) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v3_scale) _v2_length) (fun (_v10_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v10_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v3_scale) _v2_length))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_scale
    _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v3_scale _v2_length)))))

theorem rightBoundaryRescaling (_v1_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_gain :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_gain) _v3_scale)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_numerator)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_gain _v3_scale))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_gain
    _v3_scale)) (fun (_v4_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_gain)
    _v3_scale)) _v4_changed)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_gain _v3_scale))) (fun (_v5_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_gain) _v3_scale)) _v5_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_gain) _v3_scale) (fun (_v6_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_gain) _v3_scale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator _v6_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_gain
    _v3_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_gain _v3_scale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_gain _v3_scale)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_gain
    _v3_scale)) (fun (_v7_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v7_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_gain
    _v3_scale)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_gain
    _v3_scale))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_gain _v3_scale)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_numerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v2_gain _v3_scale)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v8_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_gain _v3_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v8_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_gain _v3_scale)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_numerator) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm
    _v1_numerator (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))

def exactRightSample (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v4_valid : ((∀ (_v3_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps _v2_rows
    _v3_position)) : Prop)) (_v5_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_gain :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_positiveSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_side))
    (_v11_positiveWidth : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_width))
    (_v12_positiveNumerator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_numerator))
    (_v13_positiveDenominator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v8_denominator)) (_v14_positiveGain : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain))
    (_v15_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v16_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v17_positiveScale : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_scale))
    (_v18_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_steps))) (_v20_rightBoundary : ((_v2_rows _v18_right) = ((fun (_v19_record :
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v19_record) (PSigma.mk
    _v5_side (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v15_length) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_numerator) _v8_denominator)))))) : (DeferredRowSample _v1_steps
    _v2_rows _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v15_length _v15_length _v16_scale) :=
  ((fun (_v21_record : (DeferredRowSample _v1_steps _v2_rows _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v15_length
    _v15_length _v16_scale)) => _v21_record) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain) _v16_scale) (PSigma.mk (fun (_v22_request : Unit) =>
    (writeScaledBoundary _v1_steps _v2_rows _v4_valid _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v10_positiveSide
    _v11_positiveWidth _v12_positiveNumerator _v13_positiveDenominator _v14_positiveGain _v16_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain)
    _v16_scale) _v15_length (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v15_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v7_numerator) _v17_positiveScale
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_scale
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v14_positiveGain) _v17_positiveScale) _v18_right _v20_rightBoundary (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v6_width _v15_length)) (rightBoundaryRescaling _v7_numerator _v9_gain
    _v16_scale))) (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_scale (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v14_positiveGain) _v17_positiveScale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v9_gain
    _v15_length _v15_length) _v16_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain)
    _v16_scale) _v15_length) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain)
    _v16_scale) _v15_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain)
    _v15_length)) (boundAtRightBoundary _v9_gain _v15_length _v16_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain)
    _v16_scale) _v15_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain)
    _v15_length)))))))

theorem rowValueUpper (_v1_gain : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_length :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_index : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v3_index _v2_length)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rowValue _v1_gain _v2_length _v3_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length)) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rowValue _v1_gain _v2_length _v2_length) (fun (_v5_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rowValue _v1_gain
    _v2_length _v3_index) _v5_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_gain _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain) _v3_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v2_length) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_gain _v2_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain)
    _v3_index _v2_length (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_gain))
    _v4_within)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_gain)
    _v2_length) (rightRowValue _v1_gain _v2_length))

def initialRowSample (_v1_steps : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v4_valid : ((∀ (_v3_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRowValid _v1_steps _v2_rows
    _v3_position)) : Prop)) (_v5_side : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_numerator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_denominator : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_gain :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_positiveSide : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_side))
    (_v11_positiveWidth : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v6_width))
    (_v12_positiveNumerator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_numerator))
    (_v13_positiveDenominator : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v8_denominator)) (_v14_positiveGain : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain))
    (_v15_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v16_index :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v17_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_steps))) (_v19_leftBoundary : ((_v2_rows _v17_left) = ((fun
    (_v18_record : rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.RecipeRow) => _v18_record)
    (PSigma.mk _v5_side (PSigma.mk _v6_width (PSigma.mk _v7_numerator _v8_denominator)))))) (_v20_within :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v16_index _v15_length)) : (DeferredRowSample _v1_steps _v2_rows _v5_side
    _v6_width _v7_numerator _v8_denominator _v9_gain _v15_length _v16_index (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  ((fun (_v21_record : (DeferredRowSample _v1_steps _v2_rows _v5_side _v6_width _v7_numerator _v8_denominator _v9_gain _v15_length
    _v16_index (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v21_record) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.mk (fun
    (_v22_request : Unit) => (writeScaledBoundary _v1_steps _v2_rows _v4_valid _v5_side _v6_width _v7_numerator _v8_denominator
    _v9_gain _v10_positiveSide _v11_positiveWidth _v12_positiveNumerator _v13_positiveDenominator _v14_positiveGain
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_index _v6_width _v7_numerator
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v14_positiveGain (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v17_left
    _v19_leftBoundary (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum _v6_width _v16_index) rfl)) (And.intro
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_gain (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_positiveGain
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rowValue
    _v9_gain _v15_length _v16_index) (fun (_v23_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v23_changed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain)
    _v15_length)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain)
    _v15_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_length))
    (fun (_v24_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rowValue _v9_gain _v15_length _v16_index) _v24_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rowValue
    _v9_gain _v15_length _v16_index) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain) _v15_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain) _v15_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_length))
    (rowValueUpper _v9_gain _v15_length _v16_index _v20_within)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain) _v15_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_length)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain) _v15_length))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v9_gain) _v15_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_gain
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v15_length)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v9_gain _v15_length _v16_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rowValue _v9_gain
    _v15_length _v16_index) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v25_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v25_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rowValue _v9_gain _v15_length _v16_index) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) rfl (rowValue _v9_gain _v15_length _v16_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (rowValue _v9_gain _v15_length _v16_index))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.DoublingPath

end
