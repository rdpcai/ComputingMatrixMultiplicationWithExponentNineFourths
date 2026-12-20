import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part45

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

def chooseGroupedSeparation (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type) (_v3_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v4_order _v5_steps))
    (_v7_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v8_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v9_allocation : (PrefixAllocation _v5_steps _v1_block (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v8_multiplicities)) (_v10_triplingEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v11_firstCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_secondCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_thirdCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v14_wordCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v35_triplingData : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_triplingEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) = (PSigma.fst ((PSigma.fst _v6_recipe)
    _v10_triplingEarlier))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd ((PSigma.fst
    _v6_recipe) _v7_position)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_triplingEarlier)))) (PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)))) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_triplingEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_triplingEarlier))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v7_position)))))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_firstCopies _v12_secondCopies) _v13_thirdCopies) = (_v8_multiplicities
    _v7_position)) (And (_v14_wordCount = (countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position) (fun (_v15_symbol :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (xmlSumElim% ((fun (_v16_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v15_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v11_firstCopies)) ((fun (_v17_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v15_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v18_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v15_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v12_secondCopies)) ((fun (_v19_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v15_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => _v13_thirdCopies)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v15_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v15_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v14_wordCount)
    (And ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (fun (_v20_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (xmlSumElim% ((fun (_v21_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v22_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v20_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v20_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v23_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier))) => (_v8_multiplicities _v7_position))) ((fun (_v24_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v20_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_triplingEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier))))) (xmlSumElim% ((fun (_v25_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v26_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v20_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_triplingEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier))))))) = _v1_block) ((∀ (_v27_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v27_position)) → (((fun (_v28_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v29_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v28_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v30_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v28_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v28_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v28_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v31_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v28_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier))) => (_v8_multiplicities _v7_position))) ((fun (_v32_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v28_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_triplingEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v28_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier))))) (xmlSumElim% ((fun (_v33_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v28_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v34_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v28_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_triplingEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v28_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier)))))) _v27_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop))))))))))
    (_v36_predecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v37_successorPosition : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v36_predecessor)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) (_v45_previousResult : (ReservedPrefix
    _v1_block _v2_K _v3_ring _v4_order _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor) _v6_recipe (fun (_v38_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun
    (_v39_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v38_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v40_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v38_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v41_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier))) => (_v8_multiplicities _v7_position))) ((fun (_v42_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_triplingEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier))))) (xmlSumElim% ((fun (_v43_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v44_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v38_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_triplingEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v38_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier)))))))) (_v48_coordinates : (∀ (_v46_wordCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    (PSigma (fun (_v47_lowMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))) (_v49_dotSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v50_dotPositive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v49_dotSize)) (_v51_paid :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v49_dotSize))) (_v71_singleKernel : (∀ (_v52_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v53_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v54_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v60_exactWordCount : ((countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position) (fun (_v55_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (xmlSumElim% ((fun (_v56_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v55_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v11_firstCopies)) ((fun (_v57_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v55_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v58_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v55_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v12_secondCopies)) ((fun (_v59_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v55_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => _v13_thirdCopies)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v55_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v55_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))), (∀ (_v61_longWidth :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v54_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v52_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v54_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v54_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v53_longSecondPredecessor))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))))) (packedCopies _v2_K _v3_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v2_K _v3_ring _v52_firstPredecessor _v53_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v54_shortSecondPredecessor)) (_v8_multiplicities _v7_position)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring ((fun
    (_v62_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) => _v62_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v49_dotSize (PSigma.mk _v49_dotSize (fun (_v63_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v64_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v49_dotSize)) => (fun (_v65_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v49_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v2_K _v3_ring _v49_dotSize _v64_second _v65_third)))))))) (theActualGroupedShortConvolutionTensor _v2_K _v3_ring
    _v52_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v54_shortSecondPredecessor) (fun (_v66_symbol :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (xmlSumElim% ((fun (_v67_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v66_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v11_firstCopies)) ((fun (_v68_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v66_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v69_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v66_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v12_secondCopies)) ((fun (_v70_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v66_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => _v13_thirdCopies)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v66_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v66_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount)))))))))))) (_v101_pairedKernel : (∀ (_v72_firstPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v73_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v74_shortSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v80_exactWordCount : ((countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position) (fun (_v75_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (xmlSumElim% ((fun (_v76_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v75_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v11_firstCopies)) ((fun (_v77_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v75_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v78_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v75_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v12_secondCopies)) ((fun (_v79_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v75_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => _v13_thirdCopies)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v75_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v75_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))), (∀ (_v81_longWidth :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v74_shortSecondPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v72_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v74_shortSecondPredecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v74_shortSecondPredecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v73_longSecondPredecessor))), (∀ (_v82_lowMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v83_highMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v85_low : (∀ (_v84_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v82_lowMax)))), (∀
    (_v87_high : (∀ (_v86_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v83_highMax)))), (∀
    (_v90_injective : ((∀ (_v88_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))),
    ((∀ (_v89_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))),
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v82_lowMax)
    (_v85_low _v88_left)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v82_lowMax) (_v85_low _v89_right))) →
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v83_highMax)
    (_v87_high _v88_left)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v83_highMax) (_v87_high _v89_right))) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) _v88_left) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) _v89_right))) : Prop)) : Prop)) : Prop)) : Prop)), (∀
    (_v91_factorization : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v82_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v83_highMax)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount)))),
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))))))) (packedCopies _v2_K _v3_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v2_K _v3_ring _v72_firstPredecessor _v73_longSecondPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v74_shortSecondPredecessor)) (_v8_multiplicities _v7_position)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring ((fun
    (_v92_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) => _v92_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v49_dotSize (PSigma.mk _v49_dotSize (fun (_v93_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v94_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v49_dotSize)) => (fun (_v95_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v49_dotSize)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v2_K _v3_ring _v49_dotSize _v94_second _v95_third)))))))) (theActualGroupedShortConvolutionTensor _v2_K _v3_ring
    _v72_firstPredecessor (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v74_shortSecondPredecessor) (fun (_v96_symbol :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (xmlSumElim% ((fun (_v97_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v96_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v11_firstCopies)) ((fun (_v98_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v96_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v99_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v96_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v12_secondCopies)) ((fun (_v100_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v96_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => _v13_thirdCopies)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v96_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v96_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v82_lowMax _v82_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v82_lowMax _v82_lowMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v83_highMax _v83_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v83_highMax _v83_highMax)))))))))))))))))) : (MeasuredPrefix _v1_block
    _v2_K _v3_ring _v4_order _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v6_recipe _v8_multiplicities) :=
  ((fun (_v103_ordinary : (∀ (_v102_unused : Unit), (MeasuredPrefix _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v6_recipe _v8_multiplicities))) => (xmlSumElim% ((fun (_v104_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v45_previousResult)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v36_predecessor))) => (xmlSumElim% ((fun (_v105_equal : ((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v103_ordinary Unit.unit))) ((fun (_v106_different :
    ((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => ((fun
    (_v108_factors : (PSigma (fun (_v107_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat))) => ((fun (_v109_lowMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v110_highMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (xmlSumElim% ((fun (_v111_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v109_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v110_highMax)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))))
    => (xmlSumElim% ((fun (_v112_yes : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v109_lowMax _v109_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v109_lowMax
    _v109_lowMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v109_lowMax)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v110_highMax
    _v110_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v110_highMax _v110_highMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v110_highMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount)))))) => (advancePairedGroupedTriple _v1_block _v2_K _v3_ring _v4_order _v5_steps _v6_recipe _v7_position
    _v8_multiplicities _v9_allocation _v10_triplingEarlier _v11_firstCopies _v12_secondCopies _v13_thirdCopies _v14_wordCount
    _v35_triplingData _v36_predecessor _v37_successorPosition _v45_previousResult _v104_equal _v106_different _v109_lowMax
    _v110_highMax _v111_equal _v112_yes _v49_dotSize _v50_dotPositive _v51_paid _v71_singleKernel _v101_pairedKernel))) ((fun
    (_v113_no : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v109_lowMax _v109_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v109_lowMax
    _v109_lowMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v109_lowMax)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v110_highMax
    _v110_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v110_highMax _v110_highMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v110_highMax)))))) => (_v103_ordinary Unit.unit)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v109_lowMax _v109_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v109_lowMax _v109_lowMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v109_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v110_highMax _v110_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v110_highMax _v110_highMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v110_highMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount))))))))) ((fun (_v114_different : ((((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v109_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v110_highMax)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount))) → False) : Prop)) => (_v103_ordinary Unit.unit)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v109_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v110_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v14_wordCount))))))) (PSigma.fst _v108_factors) (PSigma.snd _v108_factors))) (_v48_coordinates
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v14_wordCount))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (_v8_multiplicities _v7_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun (_v115_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v45_previousResult)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v36_predecessor)) → False) : Prop)) => (_v103_ordinary Unit.unit)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v45_previousResult)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor))))) (fun (_v116_unused : Unit) =>
    (advanceGroupedTriple _v1_block _v2_K _v3_ring _v4_order _v5_steps _v6_recipe _v7_position _v8_multiplicities _v9_allocation
    _v10_triplingEarlier _v11_firstCopies _v12_secondCopies _v13_thirdCopies _v14_wordCount _v35_triplingData _v36_predecessor
    _v37_successorPosition (consumeRemainingReserve _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v36_predecessor) _v6_recipe (fun (_v117_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v118_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v117_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v119_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v117_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities
    _v117_position))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v117_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)))) (xmlSumElim% ((fun (_v120_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v117_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier))) => (_v8_multiplicities _v7_position))) ((fun (_v121_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v117_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_triplingEarlier)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v117_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_triplingEarlier))))) (xmlSumElim% ((fun (_v122_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v117_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_triplingEarlier))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v123_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v117_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_triplingEarlier)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v117_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_triplingEarlier)))))) _v45_previousResult) _v49_dotSize _v50_dotPositive _v51_paid _v71_singleKernel
    _v101_pairedKernel)))

theorem pairedCopyCount (_v1_wordMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_lowMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_highMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_factorization : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordMax))) : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax _v3_highMax)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax _v1_wordMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax
    _v1_wordMax)))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax _v1_wordMax)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v5_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax _v3_highMax)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax)))) _v5_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v6_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax
    _v3_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax)))) _v6_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v7_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax
    _v3_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax)))) _v7_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v8_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax
    _v3_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax)))) _v8_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v9_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax
    _v3_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax)))) _v9_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v10_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax
    _v3_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax)))) _v10_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax
    _v2_lowMax)))) (fun (_v11_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax _v3_highMax)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax)))) _v11_changed)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax
    _v3_highMax))) (fun (_v12_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax _v3_highMax)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v12_changed (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax)))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v13_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax
    _v3_highMax))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_highMax)) (fun (_v14_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v14_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_two (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax _v3_highMax))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) _v3_highMax) (fun (_v15_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) _v3_highMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_highMax
    _v3_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v3_highMax _v3_highMax)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax))) (fun (_v16_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_changed))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v17_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v17_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax
    _v2_lowMax))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v2_lowMax)) (fun (_v18_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v18_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_two (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax _v2_lowMax))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) _v2_lowMax) (fun (_v19_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) _v2_lowMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_lowMax
    _v2_lowMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v2_lowMax _v2_lowMax))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v20_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v20_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax)) (fun (_v21_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v21_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v22_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v22_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v23_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v23_changed (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)) (fun (_v24_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v2_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v24_changed (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordMax) _v4_factorization)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax _v1_wordMax)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v25_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v25_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax
    _v1_wordMax))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordMax)) (fun (_v26_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v26_changed))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_two (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax _v1_wordMax))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordMax) _v1_wordMax) (fun (_v27_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordMax) _v1_wordMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v27_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax
    _v1_wordMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v1_wordMax _v1_wordMax)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax _v1_wordMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax
    _v1_wordMax))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax _v1_wordMax)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax _v1_wordMax)))) (fun (_v28_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax
    _v1_wordMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v28_changed)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_two
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax _v1_wordMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax _v1_wordMax))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax
    _v1_wordMax))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax _v1_wordMax)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax
    _v1_wordMax))) (fun (_v29_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax
    _v1_wordMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_wordMax _v1_wordMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v29_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax
    _v1_wordMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_wordMax _v1_wordMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v1_wordMax
    _v1_wordMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_wordMax _v1_wordMax))))))

theorem collectSeparationIndicators (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_entry : _v1_K) (_v4_firstLeft : _v1_K) (_v5_secondLeft : _v1_K) (_v6_firstRight : _v1_K) (_v7_secondRight : _v1_K) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v6_firstRight) _v7_secondRight)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_firstLeft _v6_firstRight))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_secondLeft _v7_secondRight))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) _v6_firstRight) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v5_secondLeft _v7_secondRight)) (fun (_v8_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v6_firstRight) _v7_secondRight)) _v8_changed))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v6_firstRight)
    _v5_secondLeft) _v7_secondRight) (fun (_v9_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v6_firstRight) _v7_secondRight)) _v9_changed))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v6_firstRight
    _v5_secondLeft)) _v7_secondRight) (fun (_v10_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v6_firstRight) _v7_secondRight)) _v10_changed))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_secondLeft
    _v6_firstRight)) _v7_secondRight) (fun (_v11_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v6_firstRight) _v7_secondRight)) _v11_changed))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft)
    _v6_firstRight) _v7_secondRight) (fun (_v12_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v6_firstRight) _v7_secondRight)) _v12_changed))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v6_firstRight _v7_secondRight)) (fun (_v13_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v6_firstRight) _v7_secondRight)) _v13_changed))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v6_firstRight) (fun (_v14_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) _v6_firstRight) _v7_secondRight))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v14_changed _v7_secondRight)))) rfl _v6_firstRight
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring _v6_firstRight))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft) _v6_firstRight)
    _v7_secondRight) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft)
    _v6_firstRight) _v7_secondRight) (fun (_v15_changed : _v1_K) => (@Eq _v1_K _v15_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft) _v6_firstRight)
    _v7_secondRight))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v6_firstRight _v7_secondRight)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft) _v6_firstRight _v7_secondRight)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_secondLeft _v6_firstRight)) _v7_secondRight)
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft) _v6_firstRight) (fun (_v16_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft) _v6_firstRight)
    _v7_secondRight) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v16_changed _v7_secondRight))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_secondLeft
    _v6_firstRight)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v5_secondLeft _v6_firstRight)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v6_firstRight _v5_secondLeft)) _v7_secondRight)
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_secondLeft _v6_firstRight) (fun
    (_v17_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_secondLeft
    _v6_firstRight)) _v7_secondRight) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) _v17_changed) _v7_secondRight))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v6_firstRight _v5_secondLeft) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_K _v2_ring
    _v5_secondLeft _v6_firstRight))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v6_firstRight)
    _v5_secondLeft) _v7_secondRight) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v6_firstRight _v5_secondLeft)) (fun (_v18_changed :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v6_firstRight
    _v5_secondLeft)) _v7_secondRight) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_changed
    _v7_secondRight))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) _v6_firstRight) _v5_secondLeft) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v6_firstRight)
    _v5_secondLeft) (fun (_v19_changed : _v1_K) => (@Eq _v1_K _v19_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v6_firstRight) _v5_secondLeft)))
    rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v3_entry _v4_firstLeft) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v6_firstRight
    _v5_secondLeft)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v6_firstRight _v5_secondLeft))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v6_firstRight)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_secondLeft _v7_secondRight))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v6_firstRight)
    _v5_secondLeft _v7_secondRight)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_firstLeft _v6_firstRight))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_secondLeft _v7_secondRight)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v3_entry _v4_firstLeft) _v6_firstRight) (fun (_v20_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry _v4_firstLeft) _v6_firstRight)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_secondLeft _v7_secondRight))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v20_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v5_secondLeft _v7_secondRight)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v3_entry
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v4_firstLeft _v6_firstRight))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring _v3_entry _v4_firstLeft _v6_firstRight)))

theorem coordinateIndicatorsRecoverWordEquality (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_wordMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_lowMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_highMax
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_low : (∀ (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax))))
    (_v9_high : (∀ (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)))) (_v12_injective : ((∀ (_v10_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))), ((∀
    (_v11_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax))), ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_left)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_right))) → ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_left)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_right))) → ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v10_left) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v11_right))) : Prop)) : Prop)) : Prop)) : Prop)) (_v13_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))) (_v14_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_right))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_right)))) =
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v14_right))) :=
  (xmlSumElim% ((fun (_v15_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_left) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v14_right))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)) _v13_left (fun (_v16_changed :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_changed)))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_changed)))) = (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_left) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v16_changed)))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (fun
    (_v17_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_left))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_left)))) _v17_changed)) (@Eq.ndrec _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left))) (fun (_v18_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_left))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_left)))) _v18_changed)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left)))) (fun (_v19_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_left))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_left)))) _v19_changed)) (@Eq.ndrec _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_left))) (fun (_v20_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_left))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_left))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v20_changed (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_left)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_left)) rfl))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)
    (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left)) rfl)) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_left) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v13_left)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_left) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v13_left)) (fun (_v21_changed : _v1_K) => (@Eq _v1_K _v21_changed (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v13_left) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_left)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theNewtonMonomialIndicatorIsOneAtAnEqualDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v13_left) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_left) rfl))) _v14_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v13_left _v14_right _v15_equal)))) ((fun (_v22_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_left) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_right)) → False) : Prop)) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (fun (_v23_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_right))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_right)))) _v23_changed)) (xmlSumElim% ((fun
    (_v24_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v13_left)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_right)))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_right)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v25_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_right))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_right)))) _v25_changed)) (@Eq.ndrec _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_right))) (fun (_v26_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_right))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_right))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_right))) _v26_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_right)) (fun (_v27_sameHigh :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_right)))) => (_v22_different
    (_v12_injective _v13_left _v14_right _v24_equal _v27_sameHigh))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_right))))))) ((fun (_v28_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_left)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_right))) → False) : Prop)) => (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_right)))) (fun (_v29_changed : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_right))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_right)))) _v29_changed)) (@Eq.ndrec _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_right))) (fun (_v30_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_right))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_right))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v30_changed (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_right)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_right)) _v28_different))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_left)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_right)))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_left))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_right))))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_left) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_right)) (@Eq.ndrec _v1_K (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_left) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_right)) (fun (_v31_changed : _v1_K) => (@Eq _v1_K _v31_changed (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v13_left) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_right)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theNewtonMonomialIndicatorIsZeroAtADifferentDegree
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v13_left) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_right) _v22_different)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_left)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v14_right))))

theorem supportedSeparationConstant (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_lastCopy : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_maximumShift :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_group :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_otherGroup : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_third :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_coefficient : _v1_K) (_v11_differentOrZero : (((((_v6_group =
    _v8_otherGroup) → False) : Prop) → (_v10_coefficient = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)))
    : Prop)) : (((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v6_group _v5_first)) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v9_third))) :=
  (xmlSumElim% ((fun (_v12_same : (_v6_group = _v8_otherGroup)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v6_group (fun (_v13_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (((triplingFinitePhaseConvolution _v1_K
    _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_changed _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v6_group _v5_first)) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v9_third))))
    (theActualSeparationConstantIsExactlyTheDirectSumCoefficient _v1_K _v2_ring _v3_lastCopy _v4_maximumShift _v6_group _v5_first
    _v7_second _v9_third _v10_coefficient) _v8_otherGroup _v12_same))) ((fun (_v14_different : (((_v6_group = _v8_otherGroup) →
    False) : Prop)) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_group _v5_first)) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v7_second _v9_third)) (fun (_v15_changed : _v1_K) => (@Eq _v1_K ((triplingFinitePhaseConvolution _v1_K
    _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v15_changed)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v9_third)) (fun (_v16_changed : _v1_K) => (@Eq
    _v1_K ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v16_changed)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v17_changed : _v1_K) => (@Eq _v1_K
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v17_changed)) (@Eq.ndrec _v1_K (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (fun (_v18_changed : _v1_K) => (@Eq _v1_K
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v18_changed)) (@Eq.ndrec _v1_K (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)))) (fun (_v19_changed : _v1_K) => (@Eq _v1_K ((triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v19_changed)) (@Eq.ndrec _v1_K (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third)))) (fun (_v20_changed : _v1_K) => (@Eq _v1_K
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy)))) _v20_changed)) (theSeparationPhaseConstantReadsOnlyTheUnshiftedCoefficient
    _v1_K _v2_ring _v3_lastCopy _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third)))) (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)))) (@Eq.ndrec _v1_K _v10_coefficient (fun (_v21_changed : _v1_K) => (@Eq _v1_K (coefficientMask
    _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third)))) (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v21_changed
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v11_differentOrZero _v14_different))) (coefficientMask
    _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))) (fun (_v22_changed : _v1_K) => (@Eq
    _v1_K (coefficientMask _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third)))) (coefficientMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) _v22_changed))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (aZeroGroupedCoefficientRemainsZeroUnderTheActualDegreeMask _v1_K _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v7_second _v9_third)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v7_second _v9_third)) (fun (_v23_changed : _v1_K) => (@Eq _v1_K _v23_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v9_third)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v7_second _v9_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_group _v5_first)) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring _v7_second _v9_third)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (fun (_v24_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v7_second _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v24_changed
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v9_third)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_group _v5_first)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_group _v5_first)) (fun (_v25_changed : _v1_K) => (@Eq
    _v1_K _v25_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v6_group _v5_first)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    _v6_group _v5_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v6_group _v5_first)) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v9_third)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (fun (_v26_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring _v6_group _v5_first)) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v26_changed (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v6_group _v5_first))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring _v7_second _v9_third)))) rfl _v10_coefficient (@Eq.ndrec _v1_K
    _v10_coefficient (fun (_v27_changed : _v1_K) => (@Eq _v1_K _v27_changed _v10_coefficient)) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v11_differentOrZero _v14_different))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision _v6_group _v8_otherGroup)))

theorem pairedSeparationConstant (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_wordMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_lowMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_highMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_low :
    (∀ (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax)))) (_v9_high : (∀ (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)))) (_v12_injective : ((∀ (_v10_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))), ((∀
    (_v11_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax))), ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_left)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_right))) → ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_left)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_right))) → ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v10_left) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v11_right))) : Prop)) : Prop)) : Prop)) : Prop)) (_v13_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))) (_v14_group :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)))
    (_v15_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax))) (_v16_otherGroup : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))) (_v17_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)))
    (_v18_coefficient : _v1_K) (_v19_supported : ((((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_group) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v16_otherGroup)) → False) : Prop) → (_v18_coefficient = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K
    _v2_ring))) : Prop)) : (((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) = ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_wordMax _v3_wordMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax _v3_wordMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax _v3_wordMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_wordMax _v3_wordMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v14_group)) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group)) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v16_otherGroup) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v17_third))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax _v3_wordMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax))))))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_first))) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v15_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v17_third))) (fun (_v20_changed : _v1_K) => (@Eq _v1_K
    ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) _v20_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))) (fun (_v21_changed : _v1_K) =>
    (@Eq _v1_K ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) _v21_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))) (fun (_v22_changed : _v1_K) =>
    (@Eq _v1_K ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) _v22_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))) (fun (_v23_changed : _v1_K) => (@Eq _v1_K ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) _v23_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (fun (_v24_changed : _v1_K) => (@Eq _v1_K ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) _v24_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_lowMax _v4_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))))) ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (fun (_v25_changed : _v1_K) => (@Eq _v1_K ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) _v25_changed)) (zeroCoefficientConvolutionSum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (fun (_v26_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))))))) => (fun (_v27_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) _v26_left) ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) _v27_right)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (@Eq.ndrec _v1_K ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))))) (fun (_v28_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v4_lowMax _v4_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))))) ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v28_changed
    ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) (supportedSeparationConstant _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v16_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)) _v18_coefficient (fun (_v29_apart : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v16_otherGroup))) → False) : Prop)) => (_v19_supported (fun (_v30_agree :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v14_group) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v16_otherGroup))) => (_v29_apart (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)) _v14_group (fun (_v31_changed :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v31_changed)))) rfl _v16_otherGroup
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group _v16_otherGroup _v30_agree))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))) (xmlSumElim% ((fun (_v32_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_group) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v16_otherGroup))) => (@Eq.ndrec _v1_K ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))))) (fun (_v33_changed : _v1_K) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) _v33_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group)) (fun (_v34_changed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v34_changed
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theActualSeparationConstantIsExactlyTheDirectSumCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v16_otherGroup)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))
    _v14_group (fun (_v35_changed : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v35_changed)))) rfl _v16_otherGroup
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group _v16_otherGroup _v32_equal)))))) ((fun (_v36_different :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v14_group) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v16_otherGroup)) → False) : Prop)) => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (fun (_v37_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) _v37_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (fun (_v38_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) _v38_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (fun (_v39_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) _v39_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (fun (_v40_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) _v40_changed)) (@Eq.ndrec _v1_K _v18_coefficient (fun (_v41_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v41_changed (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v19_supported
    _v36_different)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (fun (_v42_changed : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v42_changed (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) (fun (_v43_changed : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third)))) ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v43_changed
    ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v16_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))) (fun (_v44_changed : _v1_K) => (@Eq _v1_K _v44_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))) (fun (_v45_changed : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))) _v45_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))) (fun (_v46_changed : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))) _v46_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))) (fun (_v47_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))) _v47_changed)) (@Eq.ndrec _v1_K _v18_coefficient (fun (_v48_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v48_changed (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (_v19_supported
    _v36_different)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (fun (_v49_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v13_first)))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v49_changed (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_first)))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third)))) (fun (_v50_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v50_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third)))))))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v14_group) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v16_otherGroup))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))) (collectSeparationIndicators
    _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax) (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first)))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v17_third))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first)))) (fun (_v51_changed : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_first))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v14_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_first)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v18_coefficient _v51_changed) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v15_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v17_third))) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third))))))) rfl
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first)) (coordinateIndicatorsRecoverWordEquality _v1_K _v2_ring _v3_wordMax _v4_lowMax _v5_highMax _v7_low _v9_high
    _v12_injective _v14_group _v13_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_first))) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v15_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v17_third))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third)))) (fun (_v52_changed : _v1_K) =>
    (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v17_third))) (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v17_third)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v14_group) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v13_first))) _v52_changed))) rfl (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v15_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v17_third)) (coordinateIndicatorsRecoverWordEquality _v1_K _v2_ring _v3_wordMax _v4_lowMax _v5_highMax _v7_low
    _v9_high _v12_injective _v15_second _v17_third))) ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax _v3_wordMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax
    _v3_wordMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax _v3_wordMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax _v3_wordMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v14_group)) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group)) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v16_otherGroup) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v17_third))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax _v3_wordMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax)))))) (@Eq.ndrec _v1_K ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax _v3_wordMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax
    _v3_wordMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax _v3_wordMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax _v3_wordMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v14_group)) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group)) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v16_otherGroup) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v17_third))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax _v3_wordMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax)))))) (fun (_v53_changed : _v1_K) => (@Eq _v1_K _v53_changed ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax _v3_wordMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax
    _v3_wordMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax _v3_wordMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax _v3_wordMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v14_group)) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group)) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v14_group)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v15_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v16_otherGroup) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v17_third))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax _v3_wordMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v18_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v13_first))) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v15_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v17_third))) (supportedSeparationConstant _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax
    _v3_wordMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_wordMax _v3_wordMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v13_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v14_group) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v15_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v16_otherGroup) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) _v17_third) _v18_coefficient _v19_supported)))

theorem separationScalesAtEveryPoint (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_lastCopy : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_maximumShift :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_group :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_otherGroup : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_third :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_coefficient : _v1_K) (_v11_point : _v1_K) (_v12_fits :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) _v4_maximumShift)) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v13_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v13_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v13_coefficient))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun
    (_v14_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v14_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v14_coefficient))))))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy))) (fun (_v15_changed : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v16_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v16_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v16_coefficient))))) _v15_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v10_coefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy))) (fun (_v17_changed : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v18_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v18_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v18_coefficient))))) _v17_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v10_coefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v11_point (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)))) (fun (_v19_changed : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v20_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v20_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v20_coefficient))))) _v19_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v11_point (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy))) (fun (_v21_changed : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v22_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v22_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v22_coefficient))))) _v21_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)) (fun (_v23_changed : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v24_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v24_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v24_coefficient))))) _v23_changed)) (theClearedSeparationPhaseEvaluatesItsShiftedFiniteCoefficients _v1_K _v2_ring
    _v3_lastCopy _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))) _v11_point _v12_fits)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v11_point (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K
    _v2_ring _v11_point (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy))) (fun (_v25_changed : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient _v25_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)) (fun (_v26_changed : _v1_K) => (@Eq
    _v1_K _v26_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_K _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy))) (@Eq.ndrec _v1_K
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third)) (fun (_v27_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring _v27_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))) (fun (_v28_changed : _v1_K) => (@Eq
    _v1_K _v28_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third))))) rfl (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_K _v2_ring
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun
    (_v29_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v29_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v29_coefficient)))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)) (fun (_v30_changed : _v1_K) => (@Eq
    _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient _v30_changed))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun
    (_v31_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v31_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v31_coefficient))))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v32_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy))
    _v32_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v32_coefficient))))) (fun (_v33_changed : _v1_K) => (@Eq _v1_K _v33_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun
    (_v34_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v34_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v34_coefficient))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first))))) (triplingNewtonDifferenceProduct _v1_K
    _v2_ring _v11_point rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_lastCopy))
    (theClearedSeparationPhaseEvaluatesItsShiftedFiniteCoefficients _v1_K _v2_ring _v3_lastCopy _v4_maximumShift
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))) _v11_point _v12_fits))))

theorem pairedSeparationEvaluation (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_wordMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_lowMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_highMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_low :
    (∀ (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax)))) (_v9_high : (∀ (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)))) (_v10_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)))
    (_v11_group : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax))) (_v12_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))) (_v13_otherGroup :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)))
    (_v14_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax))) (_v15_coefficient : _v1_K) (_v16_point : _v1_K) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))))) (fun (_v17_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v12_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) _v17_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))))) _v17_coefficient))))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (fun (_v18_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) (fun (_v19_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) _v19_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) _v19_coefficient)))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) _v18_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) _v18_coefficient)))))) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) (fun (_v20_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) _v20_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) _v20_coefficient)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (fun (_v21_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v12_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) _v21_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) _v21_coefficient)))))) (fun (_v22_changed :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))))) (fun (_v23_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v12_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) _v23_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))))) _v23_coefficient))))) _v22_changed))
    (finiteScalarConvolutionEvaluation _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v12_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))) (fun (_v24_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) (fun (_v25_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) _v25_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) _v25_coefficient)))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) _v24_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) _v24_coefficient))))) (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (fun (_v26_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) (fun (_v27_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) _v27_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) _v27_coefficient)))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) _v26_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) _v26_coefficient))))) (fun (_v28_changed :
    _v1_K) => (@Eq _v1_K _v28_changed (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))) (fun (_v29_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) (fun (_v30_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) _v30_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) _v30_coefficient)))))
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) _v29_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) _v29_coefficient))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))))) (fun (_v31_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) _v31_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) _v31_coefficient)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (fun (_v32_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v12_second))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_third))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) _v32_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) _v32_coefficient))))))
    (separationScalesAtEveryPoint _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v12_second))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v13_otherGroup)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v14_third))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) (fun (_v33_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group)))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v15_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v10_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v12_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v13_otherGroup))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v14_third)))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) _v33_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax))))) _v33_coefficient))))) _v16_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)))) _v5_highMax (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group))) (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)))) _v5_highMax (theActualTriplingPhaseGapFitsItsFiniteLabelRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first)) _v5_highMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group)) _v5_highMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) _v5_highMax (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first))))
    (theActualTriplingPhaseGapFitsItsFiniteLabelRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first)) _v5_highMax (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_group)) _v5_highMax (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v11_group)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_first)) _v5_highMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v10_first))))))))

theorem separationPreservesSupport (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_lastCopy : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_maximumShift :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_group :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_otherGroup : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v9_third :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_coefficient : _v1_K) (_v11_point : _v1_K) (_v12_fits :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) _v4_maximumShift)) (_v13_vanishes : (_v10_coefficient = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring))) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v14_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v14_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v14_coefficient))))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)) :=
  (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v15_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v15_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v15_coefficient)))))) (fun (_v16_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v17_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v17_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v17_coefficient))))) _v16_changed)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    _v10_coefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v18_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy))
    _v18_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v18_coefficient)))))) (fun (_v19_changed : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v20_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient (theTriplingNewtonMonomialIndicator _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v20_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v20_coefficient))))) _v19_changed)) (separationScalesAtEveryPoint _v1_K _v2_ring _v3_lastCopy _v4_maximumShift _v5_first
    _v6_group _v7_second _v8_otherGroup _v9_third _v10_coefficient _v11_point _v12_fits)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_K _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v21_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift
    (triplingNewtonDenominatorDegree _v3_lastCopy))))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((triplingFinitePhaseConvolution _v1_K _v2_ring _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))
    (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group)
    (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v8_otherGroup _v9_third)))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy))
    _v21_coefficient) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v21_coefficient)))))) (@Eq.ndrec _v1_K _v10_coefficient (fun (_v22_changed : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v10_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun
    (_v23_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v23_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v23_coefficient)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v22_changed
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun
    (_v24_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v24_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v24_coefficient)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring) _v13_vanishes))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))) (fun (_v25_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring ((triplingFinitePhaseConvolution _v1_K _v2_ring
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring
    _v4_maximumShift (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange _v5_first _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group
    _v5_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange _v5_first
    _v6_group) (triplingGapSubtractsInTheOrderedNaturalRange _v6_group _v5_first)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K
    _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_first
    _v7_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v8_otherGroup _v9_third))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring _v3_lastCopy)) _v25_coefficient)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_K _v2_ring _v11_point
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_maximumShift (triplingNewtonDenominatorDegree _v3_lastCopy)))
    _v25_coefficient)))))))

def separateOnTwoCoordinates (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_wordMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_lowMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_highMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_low :
    (∀ (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v4_lowMax)))) (_v9_high : (∀ (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)))) (_v12_injective : ((∀ (_v10_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))), ((∀
    (_v11_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax))), ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v10_left)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low _v11_right))) → ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v10_left)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high _v11_right))) → ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) _v10_left) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    _v11_right))) : Prop)) : Prop)) : Prop)) : Prop)) (_v13_source : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v1_K)) (_v14_layout : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) (_v15_restriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    _v13_source _v14_layout)) (_v17_firstLabel : (∀ (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)))) (_v19_secondGroup : (∀ (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))))
    (_v21_secondEndpoint : (∀ (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)))) (_v23_thirdGroup : (∀ (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))))
    (_v25_thirdEndpoint : (∀ (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)))) (_v29_supported : ((∀ (_v26_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))), ((∀
    (_v27_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v14_layout))), ((∀ (_v28_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))),
    ((((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) (_v19_secondGroup _v27_column)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) (_v23_thirdGroup _v28_depth))) → False) : Prop) →
    (((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v14_layout) _v26_row _v27_column _v28_depth) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_K _v2_ring))) : Prop)) : Prop)) : Prop)) : Prop)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) _v13_source))
    (theExactChargedSeparationConstantTensor _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_wordMax _v3_wordMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v3_wordMax _v3_wordMax) _v14_layout (fun (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    (_v17_firstLabel _v30_index))) (fun (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    (_v19_secondGroup _v31_index))) (fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    (_v21_secondEndpoint _v32_index))) (fun (_v33_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    (_v23_thirdGroup _v33_index))) (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    (_v25_thirdEndpoint _v34_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))))) :=
  (PSigma.mk (fun (_v35_coefficient : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))))))) => (fun (_v36_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) => (fun (_v37_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (fun (_v38_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v14_layout))) => ((triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v36_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v37_column)))) (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v37_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v36_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v36_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v37_column))))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v37_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v36_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v14_layout) _v36_row _v37_column _v38_depth)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v36_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v21_secondEndpoint _v37_column))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v23_thirdGroup _v38_depth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v25_thirdEndpoint _v38_depth))))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v36_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v37_column)))) (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v37_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v36_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v36_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v19_secondGroup _v37_column))))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v19_secondGroup _v37_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v36_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v36_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v21_secondEndpoint _v37_column)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v23_thirdGroup _v38_depth))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v25_thirdEndpoint _v38_depth)))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) _v35_coefficient))))) (PSigma.mk (fun (_v39_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) =>
    (fun (_v40_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v14_layout))) => (fun (_v41_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) => (pairedSeparationConstant _v1_K _v2_ring
    _v3_wordMax _v4_lowMax _v5_highMax _v7_low _v9_high _v12_injective (_v17_firstLabel _v39_row) (_v19_secondGroup _v40_column)
    (_v21_secondEndpoint _v40_column) (_v23_thirdGroup _v41_depth) (_v25_thirdEndpoint _v41_depth)
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v14_layout) _v39_row _v40_column _v41_depth) (_v29_supported
    _v39_row _v40_column _v41_depth))))) (fun (_v42_point : _v1_K) => (fun (_v43_unit :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.UnitWitness _v1_K _v2_ring _v42_point)) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) _v13_source))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    _v14_layout (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (theExactChargedSeparationCoefficientArray _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    _v14_layout (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (theExactChargedSeparationCoefficientArray _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) _v14_layout (fun (_v44_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v44_index)))) (fun (_v45_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v45_index)))) (fun (_v46_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v21_secondEndpoint _v46_index)))) (fun (_v47_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v23_thirdGroup _v47_index)))) (fun (_v48_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v25_thirdEndpoint _v48_index))))) _v42_point) (fun (_v49_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v49_index)))) (fun (_v50_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v50_index)))) (fun (_v51_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v21_secondEndpoint _v51_index)))) (fun (_v52_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v23_thirdGroup _v52_index)))) (fun (_v53_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v25_thirdEndpoint _v53_index))))) _v42_point)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    _v14_layout (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (fun (_v54_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))))))) => (fun (_v55_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) =>
    (fun (_v56_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v14_layout))) => (fun (_v57_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) => ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v55_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v56_column)))) (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v56_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v55_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v55_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v56_column))))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v56_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v55_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v14_layout) _v55_row _v56_column _v57_depth)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v55_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v21_secondEndpoint _v56_column))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v23_thirdGroup _v57_depth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v25_thirdEndpoint _v57_depth))))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v55_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v56_column)))) (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v56_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v55_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v55_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v19_secondGroup _v56_column))))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v19_secondGroup _v56_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v55_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v55_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v21_secondEndpoint _v56_column)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v23_thirdGroup _v57_depth))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v25_thirdEndpoint _v57_depth)))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) _v54_coefficient))))) _v42_point) ((PSigma.snd
    (PSigma.snd (theChargedTriplingSeparationHasTheActualPolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) _v13_source)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    _v14_layout (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (theExactChargedSeparationCoefficientArray _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) _v14_layout (fun (_v58_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v58_index)))) (fun (_v59_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v59_index)))) (fun (_v60_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v21_secondEndpoint _v60_index)))) (fun (_v61_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v23_thirdGroup _v61_index)))) (fun (_v62_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v25_thirdEndpoint _v62_index))))) _v42_point) ((PSigma.snd (PSigma.snd
    (theChargedTriplingSeparationHasTheActualPolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) _v13_source _v14_layout _v15_restriction
    (fun (_v63_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v14_layout))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v63_index)))) (fun (_v64_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v64_index)))) (fun (_v65_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v21_secondEndpoint _v65_index)))) (fun (_v66_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v23_thirdGroup _v66_index)))) (fun (_v67_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v25_thirdEndpoint _v67_index)))) (fun (_v68_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) => (fun (_v69_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (fun (_v70_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v14_layout))) => (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v68_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v21_secondEndpoint _v69_column))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v68_row))) _v4_lowMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v21_secondEndpoint _v69_column))) _v4_lowMax (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v68_row))) _v4_lowMax (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v68_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v21_secondEndpoint _v69_column))) _v4_lowMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v21_secondEndpoint _v69_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v4_lowMax _v4_lowMax) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v71_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) =>
    (fun (_v72_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    _v14_layout))) => (fun (_v73_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v71_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v72_column)))) (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v72_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v71_row))))) _v4_lowMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v71_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v72_column))))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v72_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v71_row))))) _v4_lowMax (theActualTriplingPhaseGapFitsItsFiniteLabelRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v72_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v71_row))) _v4_lowMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v72_column))) _v4_lowMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v72_column)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v71_row))) _v4_lowMax (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v71_row)))))
    (theActualTriplingPhaseGapFitsItsFiniteLabelRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v72_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v71_row))) _v4_lowMax (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v72_column))) _v4_lowMax (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v72_column))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v71_row))) _v4_lowMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v71_row))))))))) (fun (_v74_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) => (fun (_v75_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (fun (_v76_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v14_layout))) => (fun (_v77_apart : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v75_column))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v23_thirdGroup _v76_depth)))) → False) : Prop)) => ((_v29_supported _v74_row _v75_column _v76_depth) (fun
    (_v78_agree : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) (_v19_secondGroup _v75_column)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) (_v23_thirdGroup _v76_depth)))) => (_v77_apart (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))
    (_v19_secondGroup _v75_column) (fun (_v79_changed : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v75_column))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low _v79_changed)))) rfl (_v23_thirdGroup _v76_depth)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_wordMax) (_v19_secondGroup _v75_column) (_v23_thirdGroup _v76_depth) _v78_agree)))))))))))) _v42_point _v43_unit) (fun
    (_v80_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v14_layout))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v80_index)))) (fun (_v81_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v81_index)))) (fun (_v82_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v21_secondEndpoint _v82_index)))) (fun (_v83_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v23_thirdGroup _v83_index)))) (fun (_v84_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v25_thirdEndpoint _v84_index)))) (fun (_v85_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) => (fun (_v86_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (fun (_v87_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v14_layout))) => (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v85_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v21_secondEndpoint _v86_column))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v85_row))) _v5_highMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v21_secondEndpoint _v86_column))) _v5_highMax (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v85_row))) _v5_highMax (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v85_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v21_secondEndpoint _v86_column))) _v5_highMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v21_secondEndpoint _v86_column))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_highMax _v5_highMax) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun
    (_v88_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v14_layout))) => (fun (_v89_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) => (fun (_v90_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v88_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v89_column)))) (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v89_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v88_row))))) _v5_highMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v88_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v19_secondGroup _v89_column))))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v19_secondGroup _v89_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v88_row))))) _v5_highMax (theActualTriplingPhaseGapFitsItsFiniteLabelRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v89_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v88_row))) _v5_highMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v19_secondGroup _v89_column))) _v5_highMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v89_column)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v88_row))) _v5_highMax (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v88_row)))))
    (theActualTriplingPhaseGapFitsItsFiniteLabelRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v19_secondGroup _v89_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v88_row))) _v5_highMax (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v89_column))) _v5_highMax (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v19_secondGroup _v89_column))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v88_row))) _v5_highMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v88_row))))))))) (fun (_v91_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) => (fun (_v92_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (fun (_v93_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v14_layout))) => (fun (_v94_apart : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v19_secondGroup _v92_column))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v23_thirdGroup _v93_depth)))) → False) : Prop)) => (separationPreservesSupport _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v91_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v92_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v21_secondEndpoint _v92_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v23_thirdGroup _v93_depth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v25_thirdEndpoint _v93_depth))) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v14_layout)
    _v91_row _v92_column _v93_depth) _v42_point (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v91_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v92_column))))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v92_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v91_row))))) _v4_lowMax (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v91_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v92_column)))) (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v92_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v91_row))))) _v4_lowMax
    (theActualTriplingPhaseGapFitsItsFiniteLabelRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v92_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v91_row))) _v4_lowMax (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v92_column))) _v4_lowMax (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v92_column))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v91_row))) _v4_lowMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v91_row))))) (theActualTriplingPhaseGapFitsItsFiniteLabelRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v92_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v91_row))) _v4_lowMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v92_column))) _v4_lowMax
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v92_column)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_succ_inv
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v91_row))) _v4_lowMax (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v91_row)))))) ((fun (_v95_apart
    : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_highMax) (_v9_high (_v19_secondGroup _v92_column))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v23_thirdGroup _v93_depth)))) → False) :
    Prop)) => ((_v29_supported _v91_row _v92_column _v93_depth) (fun (_v96_agree :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax)
    (_v19_secondGroup _v92_column)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) (_v23_thirdGroup _v93_depth)))) => (_v95_apart (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))
    (_v19_secondGroup _v92_column) (fun (_v97_changed : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v92_column))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high _v97_changed)))) rfl (_v23_thirdGroup
    _v93_depth) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_wordMax) (_v19_secondGroup _v92_column) (_v23_thirdGroup
    _v93_depth) _v96_agree)))))) _v94_apart))))))))) _v42_point _v43_unit)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K
    _v2_ring _v14_layout (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))) (theExactChargedSeparationCoefficientArray _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    _v14_layout (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (theExactChargedSeparationCoefficientArray _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) _v14_layout (fun (_v98_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v98_index)))) (fun (_v99_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v99_index)))) (fun (_v100_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v21_secondEndpoint _v100_index)))) (fun (_v101_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v23_thirdGroup _v101_index)))) (fun (_v102_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v25_thirdEndpoint _v102_index))))) _v42_point) (fun (_v103_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v103_index)))) (fun (_v104_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v104_index)))) (fun (_v105_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v21_secondEndpoint _v105_index)))) (fun (_v106_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v23_thirdGroup _v106_index)))) (fun (_v107_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v25_thirdEndpoint _v107_index))))) _v42_point)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedPolynomialValue _v1_K _v2_ring
    _v14_layout (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (fun (_v108_coefficient :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax)))))))) => (fun (_v109_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) =>
    (fun (_v110_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K _v14_layout))) => (fun (_v111_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) => ((triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) (triplingFinitePhaseConvolution _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax
    _v4_lowMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax _v4_lowMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v4_lowMax _v4_lowMax)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v109_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v110_column)))) (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v19_secondGroup _v110_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v17_firstLabel _v109_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v109_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v110_column))))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v19_secondGroup _v110_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v109_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v14_layout) _v109_row _v110_column _v111_depth)
    (theTriplingNewtonMonomialIndicator _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v17_firstLabel _v109_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v21_secondEndpoint _v110_column))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax) (_v7_low (_v23_thirdGroup _v111_depth)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v4_lowMax)
    (_v7_low (_v25_thirdEndpoint _v111_depth))))))) (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_lowMax
    _v4_lowMax)))) (triplingFinitePhaseConvolution _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax
    _v5_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v5_highMax _v5_highMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax
    _v5_highMax)))) (triplingSingleMonomialAtFiniteDegree _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v5_highMax _v5_highMax) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v109_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v110_column)))) (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v19_secondGroup _v110_column))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v109_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (triplingGapSubtractsInTheOrderedNaturalRange
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v109_row))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v19_secondGroup _v110_column))))
    (triplingGapSubtractsInTheOrderedNaturalRange (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v19_secondGroup _v110_column)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v17_firstLabel _v109_row)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_K _v2_ring) (theTriplingNewtonMonomialIndicator _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v17_firstLabel _v109_row)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v21_secondEndpoint _v110_column)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax)
    (_v9_high (_v23_thirdGroup _v111_depth))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_highMax) (_v9_high (_v25_thirdEndpoint _v111_depth)))))))
    (theTriplingNewtonDenominatorHasActualFiniteCoefficients _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_highMax _v5_highMax))))) _v108_coefficient))))) _v42_point) (fun
    (_v112_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    _v14_layout))) => _v112_row) (fun (_v113_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) => _v113_column) (fun (_v114_depth :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K _v14_layout))) =>
    _v114_depth) (fun (_v115_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K _v14_layout))) => (fun (_v116_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K _v14_layout))) =>
    (fun (_v117_depth : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    _v14_layout))) => (pairedSeparationEvaluation _v1_K _v2_ring _v3_wordMax _v4_lowMax _v5_highMax _v7_low _v9_high
    (_v17_firstLabel _v115_row) (_v19_secondGroup _v116_column) (_v21_secondEndpoint _v116_column) (_v23_thirdGroup _v117_depth)
    (_v25_thirdEndpoint _v117_depth) ((rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K _v14_layout) _v115_row
    _v116_column _v117_depth) _v42_point))))))))))

def splitCoordinateDiagonals (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_left : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_right : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_tensor : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v4_right)) _v5_tensor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_left)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v4_right)
    _v5_tensor))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v4_right)) _v5_tensor)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_left)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v4_right))
    _v5_tensor) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_left)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v4_right)
    _v5_tensor)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_left _v4_right))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_left)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v4_right))
    _v5_tensor _v5_tensor
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedDiagonalProductSplit _v1_K
    _v2_ring _v3_left _v4_right)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v1_K
    _v2_ring _v5_tensor))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v3_left)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v4_right)
    _v5_tensor))

def feedCoordinateWords (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K))
    (_v3_firstPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_longSecondPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_shortSecondLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_wordCountPredecessor :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_firstPayloadSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_secondPayloadSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_thirdPayloadSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_selectedWords : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v6_wordLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)))
    (_v15_selectedWordsInjective : (∀ (_v12_firstCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))), (∀ (_v13_secondCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))), (∀ (_v14_sameCode : ((_v11_selectedWords _v12_firstCode) = (_v11_selectedWords
    _v13_secondCode))), (_v12_firstCode = _v13_secondCode))))) (_v16_firstAxisWords :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v6_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize))) (_v17_secondAxisWords
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength))) _v6_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) (_v18_thirdAxisWords : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength))) _v6_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))))
    (_v21_secondAxisHasSelectedLabels : (∀ (_v19_outputCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize)))), (∀
    (_v20_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)),
    ((theTriplingSectorHasAnExactNaturalLabel _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)) (_v17_secondAxisWords _v19_outputCoordinate _v20_wordPosition))
    (triplingSectorIntervalHasAnExecutableDecision _v5_shortSecondLength (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)) (_v17_secondAxisWords _v19_outputCoordinate _v20_wordPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    (_v11_selectedWords (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v19_outputCoordinate)))) _v20_wordPosition))))))
    (_v24_thirdAxisHasSelectedLabels : (∀ (_v22_outputCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize)))), (∀
    (_v23_wordPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_wordLength)),
    ((theTriplingSectorHasAnExactNaturalLabel (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor
    _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength)) (_v18_thirdAxisWords _v22_outputCoordinate
    _v23_wordPosition)) (triplingSectorIntervalHasAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_firstPredecessor _v5_shortSecondLength) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_firstPredecessor _v5_shortSecondLength) _v5_shortSecondLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength)) (_v18_thirdAxisWords _v22_outputCoordinate _v23_wordPosition)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_wordLength
    (_v11_selectedWords (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v22_outputCoordinate)))) _v23_wordPosition)))))) (_v25_lowMax :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v26_highMax : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v28_low
    : (∀ (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_lowMax)))) (_v30_high : (∀ (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))), (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_highMax)))) (_v33_injective : ((∀ (_v31_left :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))), ((∀ (_v32_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))),
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_lowMax)
    (_v28_low _v31_left)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_lowMax) (_v28_low _v32_right))) →
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_highMax)
    (_v30_high _v31_left)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v26_highMax) (_v30_high _v32_right))) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v31_left) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v32_right))) : Prop)) : Prop)) : Prop)) :
    Prop)) (_v34_factorization : ((rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_lowMax) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v26_highMax)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor))) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)))))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength)) (theExactChargedSeparationConstantTensor _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize
    _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords) (fun (_v35_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v35_first)))) (fun
    (_v36_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v36_second)))) (fun
    (_v37_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v37_second))))))
    (fun (_v38_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v38_third)))) (fun
    (_v39_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v39_third)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v25_lowMax _v25_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v25_lowMax
    _v25_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v26_highMax _v26_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v26_highMax _v26_highMax)))))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v26_highMax _v26_highMax)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v25_lowMax _v25_lowMax)))) (fun (_v40_changed :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PolynomialRestrictionStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring _v40_changed)
    (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength) _v6_wordLength)) (theExactChargedSeparationConstantTensor _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize
    _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords) (fun (_v41_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v41_first)))) (fun
    (_v42_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v42_second)))) (fun
    (_v43_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v43_second))))))
    (fun (_v44_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v44_third)))) (fun
    (_v45_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v45_third)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v25_lowMax _v25_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v25_lowMax
    _v25_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v26_highMax _v26_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v26_highMax _v26_highMax)))))))
    (prependTheActualLinearRestrictionToThePolynomialStage _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v26_highMax
    _v26_highMax))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v25_lowMax _v25_lowMax))))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v26_highMax _v26_highMax))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v25_lowMax _v25_lowMax)))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength))) (theExactChargedSeparationConstantTensor _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_wordCountPredecessor
    _v7_wordCountPredecessor) (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize
    _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords) (fun (_v46_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v46_first)))) (fun
    (_v47_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v47_second)))) (fun
    (_v48_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v48_second))))))
    (fun (_v49_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v49_third)))) (fun
    (_v50_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v50_third)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v25_lowMax _v25_lowMax) (triplingNewtonDenominatorDegree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v25_lowMax
    _v25_lowMax)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v26_highMax _v26_highMax) (triplingNewtonDenominatorDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v26_highMax _v26_highMax))))) (splitCoordinateDiagonals _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v26_highMax _v26_highMax)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v25_lowMax _v25_lowMax))) (packedCopies _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength)) (separateOnTwoCoordinates _v1_K _v2_ring _v7_wordCountPredecessor _v25_lowMax
    _v26_highMax _v28_low _v30_high _v33_injective (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle
    _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength) _v6_wordLength)
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedCopies _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength) _v6_wordLength) (theActualChargedWordLayoutTensor _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor
    _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords)
    (fun (_v51_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v8_firstPayloadSize))) =>
    (theTriplingWordAddressesItsExactFirstAxis _v1_K _v2_ring (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring
    _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength) _v6_wordLength (_v16_firstAxisWords _v51_coordinate)))
    (fun (_v52_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (theTriplingWordAddressesItsExactSecondAxis _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength (_v17_secondAxisWords _v52_coordinate))) (fun (_v53_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (theTriplingWordAddressesItsExactThirdAxis _v1_K _v2_ring
    (theExactZeroWeightTensorOfTheFirstTriplingCycle _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor
    _v5_shortSecondLength) _v6_wordLength (_v18_thirdAxisWords _v53_coordinate))) (fun (_v54_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun (_v55_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize
    _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun
    (_v56_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)))) => rfl)))) (fun (_v57_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize))) => (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v8_firstPayloadSize)) _v57_first))) (fun (_v58_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v58_second))) (fun
    (_v59_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)))) => (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v59_second)))))
    (fun (_v60_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v60_third))) (fun
    (_v61_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)))) => (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize)) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v61_third))))) (fun
    (_v62_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun (_v63_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize
    _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun
    (_v64_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (theActualChargedWordLayoutTensor _v1_K _v2_ring _v3_firstPredecessor _v4_longSecondPredecessor _v5_shortSecondLength
    _v6_wordLength _v7_wordCountPredecessor _v8_firstPayloadSize _v9_secondPayloadSize _v10_thirdPayloadSize _v16_firstAxisWords
    _v17_secondAxisWords _v18_thirdAxisWords)))) => (fun (_v65_differentGroups :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v63_second))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v64_third)))) →
    False) : Prop)) => (differentActualSelectedTriplingWordsHaveZeroCrossCoefficient _v1_K _v2_ring _v3_firstPredecessor
    _v4_longSecondPredecessor _v5_shortSecondLength _v6_wordLength (_v16_firstAxisWords _v62_first) (_v17_secondAxisWords
    _v63_second) (_v18_thirdAxisWords _v64_third) (_v11_selectedWords (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v63_second)))
    (_v11_selectedWords (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v64_third))) (_v21_secondAxisHasSelectedLabels _v63_second)
    (_v24_thirdAxisHasSelectedLabels _v64_third) (fun (_v66_sameWord : ((_v11_selectedWords (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v63_second))) =
    (_v11_selectedWords (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v64_third))))) => (_v65_differentGroups (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v63_second)) (fun (_v67_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v63_second))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v67_replaceCoordinate))) rfl (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v64_third))
    (_v15_selectedWordsInjective (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) _v9_secondPayloadSize))) _v63_second)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v7_wordCountPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v7_wordCountPredecessor) _v10_thirdPayloadSize))) _v64_third))
    _v66_sameWord))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v7_wordCountPredecessor _v7_wordCountPredecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v7_wordCountPredecessor _v7_wordCountPredecessor))))) (pairedCopyCount
    _v7_wordCountPredecessor _v25_lowMax _v26_highMax _v34_factorization))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
