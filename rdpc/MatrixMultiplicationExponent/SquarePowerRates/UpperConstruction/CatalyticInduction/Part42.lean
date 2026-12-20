import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part41

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

def measuredMidpointWithSide (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type) (_v3_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v4_order _v5_steps))
    (_v7_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v8_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v9_allocation : (PrefixAllocation _v5_steps _v1_block (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v8_multiplicities)) (_v10_leftEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v11_rightEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v12_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_leftCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_rightCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v15_wordCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v36_midpointData : (And (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_leftEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v11_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_radius) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position))
    = (PSigma.fst ((PSigma.fst _v6_recipe) _v10_leftEarlier))) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) =
    (PSigma.fst ((PSigma.fst _v6_recipe) _v11_rightEarlier))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier))) _v12_radius)) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))
    _v12_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier))))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier))))))))))))))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_leftCopies _v14_rightCopies) = (_v8_multiplicities _v7_position)) (And
    (_v15_wordCount = (countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position) (fun (_v16_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v17_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v13_leftCopies)) ((fun (_v18_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumElim% ((fun (_v19_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v14_rightCopies)) ((fun (_v20_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier)))))) (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))))) _v13_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier))))) _v14_rightCopies)))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v21_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun
    (_v22_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v21_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v23_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v21_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v21_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v24_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))) => _v13_leftCopies)) ((fun (_v25_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))))) (xmlSumElim% ((fun (_v26_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier))) => _v14_rightCopies)) ((fun (_v27_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier))))))) = _v1_block) ((∀ (_v28_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v28_position)) → (((fun (_v29_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v30_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v29_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v31_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v29_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v29_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v32_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))) => _v13_leftCopies)) ((fun (_v33_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))))) (xmlSumElim% ((fun (_v34_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier))) => _v14_rightCopies)) ((fun (_v35_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier)))))) _v28_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)))))))
    (_v37_predecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v38_successorPosition : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) (_v39_midpointPayoff :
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
    _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v13_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v14_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v15_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v13_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v14_rightCopies))))) (_v40_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v41_catalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v42_resultSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v48_geometry : (MeasuredGeometry _v1_block _v2_K _v3_ring (PSigma.fst _v4_order) _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor) _v40_diagonalSize _v41_catalystSide _v42_resultSide (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) (fun (_v43_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v44_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v45_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v45_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v45_row))) _v44_row) ((fun (_v46_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v46_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier) _v13_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v44_row))) _v43_row) ((fun
    (_v47_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v47_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier) _v14_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v43_row))))))
    (_v63_dividesWithWitness : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v49_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v50_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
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
    _v10_leftEarlier) _v13_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v52_row))) _v51_row) ((fun
    (_v55_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v55_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier) _v14_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v51_row))) _v49_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v42_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v56_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v57_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v57_row))))) _v56_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v58_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v59_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v60_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v60_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v60_row))) _v59_row) ((fun (_v61_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v61_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier) _v13_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v59_row))) _v58_row) ((fun
    (_v62_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v62_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier) _v14_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v58_row))) _v56_row))))))))
    (_v64_rightCase : ((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) :
    Prop)) (_v65_rightCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v42_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))))
    : (MeasuredPrefix _v1_block _v2_K _v3_ring _v4_order _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v6_recipe _v8_multiplicities) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_diagonalSize (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v41_catalystSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (PSigma.mk (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v42_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))) (PSigma.mk (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor)) (fun (_v66_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (MeasuredGeometry _v1_block _v2_K _v3_ring (PSigma.fst _v4_order)
    _v5_steps _v66_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_diagonalSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v41_catalystSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v42_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))) (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) _v8_multiplicities)))
    (measuredMidpointGeometry _v1_block _v2_K _v3_ring _v4_order _v5_steps _v6_recipe _v7_position _v8_multiplicities
    _v9_allocation _v10_leftEarlier _v11_rightEarlier _v12_radius _v13_leftCopies _v14_rightCopies _v15_wordCount
    _v36_midpointData _v37_predecessor _v40_diagonalSize _v41_catalystSide _v42_resultSide _v48_geometry _v64_rightCase
    _v65_rightCase) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) _v38_successorPosition) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v42_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v67_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v68_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v68_row))))) _v67_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v67_row)))))) (fun (_v69_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v70_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v71_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v71_row))))) _v70_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v70_row))))) _v69_rewriteNatural))
    (catalyticMidpointThirdCaseCostBeforeTransportAtBlockAtOrder _v1_block _v4_order _v5_steps _v6_recipe _v7_position
    _v8_multiplicities _v9_allocation _v10_leftEarlier _v11_rightEarlier _v12_radius _v13_leftCopies _v14_rightCopies
    _v15_wordCount _v36_midpointData _v37_predecessor _v39_midpointPayoff _v42_resultSide _v63_dividesWithWitness _v64_rightCase
    _v65_rightCase) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v42_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v72_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v73_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v73_row))))) _v72_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v72_row)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v42_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v74_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v75_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v75_row))))) _v74_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v74_row)))))) (fun (_v76_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v42_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v77_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v78_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v78_row))))) _v77_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v77_row)))))) _v76_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun (_v79_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v42_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v80_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v81_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v81_row))))) _v80_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v80_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v42_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))) _v79_rewriteNatural) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v82_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v83_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v83_row))))) _v82_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v82_row)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v84_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v84_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v85_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v85_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finite_orbit_power_addition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v86_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) _v86_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))) (fun (_v87_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v87_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v42_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v88_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v89_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v89_row))))) _v88_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v88_row)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)) (fun (_v90_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v42_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v91_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v92_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v92_row))))) _v91_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v91_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v42_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v90_rewriteNatural))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v93_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v94_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v94_row))))) _v93_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v93_row)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v38_successorPosition)))))))

def measuredMidpointWithoutCopies (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type) (_v3_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v4_order _v5_steps))
    (_v7_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v8_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v9_leftEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v10_rightEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) (_v11_radius :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v12_leftCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v13_rightCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v35_midpointData : (And (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v9_leftEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v11_radius) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position))
    = (PSigma.fst ((PSigma.fst _v6_recipe) _v9_leftEarlier))) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) =
    (PSigma.fst ((PSigma.fst _v6_recipe) _v10_rightEarlier))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v9_leftEarlier))) _v11_radius)) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v10_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))
    _v11_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v9_leftEarlier))))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v10_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v9_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v9_leftEarlier))))))))))))))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies _v13_rightCopies) = (_v8_multiplicities _v7_position)) (And
    (_v14_wordCount = (countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position) (fun (_v15_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v9_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v9_leftEarlier)))))) (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v14_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v9_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_rightEarlier))))) _v12_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v10_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v9_leftEarlier))))) _v13_rightCopies)))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v20_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun
    (_v21_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v20_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v22_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v20_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v20_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v23_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier))) => _v12_leftCopies)) ((fun (_v24_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier))))) (xmlSumElim% ((fun (_v25_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier))) => _v13_rightCopies)) ((fun (_v26_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v20_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier))))))) = _v1_block) ((∀ (_v27_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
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
    _v9_leftEarlier))) => _v12_leftCopies)) ((fun (_v32_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v28_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v28_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier))))) (xmlSumElim% ((fun (_v33_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v28_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier))) => _v13_rightCopies)) ((fun (_v34_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v28_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v28_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier)))))) _v27_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)))))))
    (_v36_predecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v37_successorPosition : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v36_predecessor)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) (_v38_diagonalSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v39_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v40_resultSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v46_geometry : (MeasuredGeometry _v1_block _v2_K
    _v3_ring (PSigma.fst _v4_order) _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor) _v38_diagonalSize _v39_catalystSide
    _v40_resultSide (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v6_recipe) (fun (_v41_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v42_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v43_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v43_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v43_row))) _v42_row) ((fun (_v44_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v44_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v42_row))) _v41_row) ((fun (_v45_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v45_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v41_row))))))
    (_v61_dividesWithWitness : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v47_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v48_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v48_row))))) _v47_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v49_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v50_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v51_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v51_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v51_row))) _v50_row) ((fun (_v52_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v52_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v50_row))) _v49_row) ((fun (_v53_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v53_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v49_row))) _v47_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v36_predecessor)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v54_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v55_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v55_row))))) _v54_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v56_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v57_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v58_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v58_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v58_row))) _v57_row) ((fun (_v59_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v59_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v57_row))) _v56_row) ((fun (_v60_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v60_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v56_row))) _v54_row))))))))
    (_v62_leftCase : ((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :
    (MeasuredPrefix _v1_block _v2_K _v3_ring _v4_order _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v6_recipe _v8_multiplicities) :=
  (PSigma.mk _v38_diagonalSize (PSigma.mk _v39_catalystSide (PSigma.mk _v40_resultSide (PSigma.mk (pullBackMeasuredGeometry
    _v1_block _v2_K _v3_ring (PSigma.fst _v4_order) _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v38_diagonalSize _v39_catalystSide _v40_resultSide (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) (fun (_v63_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v64_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v65_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v65_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v65_row))) _v64_row) ((fun (_v66_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v66_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v64_row))) _v63_row) ((fun (_v67_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v67_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v63_row))))
    (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) _v8_multiplicities) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor)) (fun (_v68_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v36_predecessor) _v68_rewriteNatural)) (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun
    (_v69_theCurrentFiniteOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v69_theCurrentFiniteOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v69_theCurrentFiniteOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v70_thePreviousFiniteOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v71_thePreviousOrdinalIsAtMostItsSuccessor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v70_thePreviousFiniteOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v70_thePreviousFiniteOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v70_thePreviousFiniteOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v70_thePreviousFiniteOrdinal)
    _v71_thePreviousOrdinalIsAtMostItsSuccessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v37_successorPosition) (liftActualRowMovementUnderThePrefixAndCatalyst _v2_K _v3_ring (mixedPackedConvolutions
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) _v8_multiplicities)
    (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) (fun (_v72_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v73_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v74_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v74_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v74_row))) _v73_row) ((fun (_v75_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v75_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v73_row))) _v72_row) ((fun (_v76_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v76_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v72_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v36_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v38_diagonalSize _v39_catalystSide (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v36_predecessor)) (fun (_v77_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor) _v77_rewriteNatural))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v78_theCurrentFiniteOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v78_theCurrentFiniteOrdinal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v78_theCurrentFiniteOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v79_thePreviousFiniteOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v80_thePreviousOrdinalIsAtMostItsSuccessor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v79_thePreviousFiniteOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v79_thePreviousFiniteOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v79_thePreviousFiniteOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v79_thePreviousFiniteOrdinal)
    _v80_thePreviousOrdinalIsAtMostItsSuccessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v37_successorPosition) (mixedPackedCopiesRespectEachRowCount _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) _v8_multiplicities (fun (_v81_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v82_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v83_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v83_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v83_row))) _v82_row) ((fun (_v84_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v84_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v82_row))) _v81_row) ((fun (_v85_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v85_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v81_row))) (fun (_v86_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v87_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v88_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v89_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v89_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v89_row))) _v88_row) ((fun (_v90_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v90_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v88_row))) _v87_row) ((fun (_v91_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v91_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v87_row))) _v86_row) (fun
    (_v92_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v92_rewriteNatural ((fun (_v93_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v94_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v95_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v95_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v95_row))) _v94_row) ((fun (_v96_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v96_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v94_row))) _v93_row) ((fun (_v97_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v97_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v93_row))) _v86_row))) rfl
    (_v8_multiplicities _v86_row) ((fun (_v98_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v99_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v99_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v99_row))) _v98_row) ((fun (_v100_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v100_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row)) (fun
    (_v101_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v102_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v103_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v104_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v104_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v104_row))) _v103_row) ((fun
    (_v105_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v105_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v103_row))) _v102_row) ((fun
    (_v106_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v106_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v102_row))) _v98_row)
    _v101_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v107_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v107_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v107_row))) _v98_row)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v108_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v109_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v110_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v111_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v111_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v111_row))) _v110_row) ((fun
    (_v112_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v112_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v110_row))) _v109_row) ((fun
    (_v113_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v113_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v109_row))) _v98_row)
    _v108_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v114_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v114_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v114_row))) _v98_row)
    ((fun (_v115_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v115_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row)) (fun (_v116_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v117_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v118_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v119_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v119_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v119_row))) _v118_row) ((fun
    (_v120_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v120_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v118_row))) _v117_row) ((fun
    (_v121_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v121_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v117_row))) _v98_row)
    _v116_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v122_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v122_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v122_row))) _v98_row) ((fun
    (_v123_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v123_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v124_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v125_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v126_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v127_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v127_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v127_row))) _v126_row) ((fun
    (_v128_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v128_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v126_row))) _v125_row) ((fun
    (_v129_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v129_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v125_row))) _v98_row)
    _v124_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v130_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v130_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row) (fun
    (_v131_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v132_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v132_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v132_row))) _v98_row)
    ((fun (_v133_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v133_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row)) ((fun (_v134_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v134_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v135_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v135_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v135_row))) _v98_row) ((fun
    (_v136_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v136_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row)) _v131_rewriteNatural)))
    rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v98_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v137_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v138_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v138_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row) _v137_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_rightCopies (fun (_v139_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v98_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v98_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v139_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    _v13_rightCopies (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v12_leftCopies _v13_rightCopies) (fun (_v140_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v13_rightCopies _v140_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_rightCopies) (fun (_v141_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v141_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies _v13_rightCopies)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_leftCopies
    _v13_rightCopies _v13_rightCopies (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v12_leftCopies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v13_rightCopies)) _v13_rightCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v13_rightCopies))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (_v8_multiplicities _v7_position) (fun (_v142_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies
    _v13_rightCopies) _v142_rewriteNatural)) (And.left (And.right _v35_midpointData))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v62_leftCase)))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (TriplingAllocationArithmetic.natSelector_constant (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v98_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((fun (_v143_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v143_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v143_row))) _v98_row) ((fun
    (_v144_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v144_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v145_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v145_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v145_row))) _v98_row) ((fun
    (_v146_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v146_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v147_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v147_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v147_row))) _v98_row)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun
    (_v148_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v148_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row) (fun (_v149_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v150_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v150_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v150_row))) _v98_row)
    ((fun (_v151_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v151_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v152_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v152_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v152_row))) _v98_row)
    _v149_rewriteNatural))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v98_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v9_leftEarlier) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v153_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v154_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v154_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row) _v153_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v12_leftCopies (fun (_v155_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v98_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v98_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v155_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    _v12_leftCopies (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v12_leftCopies _v13_rightCopies) (fun (_v156_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v12_leftCopies _v156_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v157_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v157_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies _v13_rightCopies)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v12_leftCopies _v12_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_rightCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v12_leftCopies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v13_rightCopies)) _v12_leftCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v12_leftCopies)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v8_multiplicities _v7_position) (fun (_v158_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies _v13_rightCopies) _v158_rewriteNatural)) (And.left
    (And.right _v35_midpointData)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v62_leftCase))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (TriplingAllocationArithmetic.natSelector_constant
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v98_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v9_leftEarlier) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v159_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v159_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v159_row))) _v98_row)
    ((fun (_v160_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v160_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v161_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v162_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v162_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v162_row))) _v98_row)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v163_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v163_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v163_row))) _v98_row)
    _v161_rewriteNatural))) rfl ((fun (_v164_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v164_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v165_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v165_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row) (fun
    (_v166_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v166_rewriteNatural ((fun (_v167_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v167_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v98_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (fun (_v168_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v169_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v169_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v98_row)
    _v168_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v8_multiplicities _v7_position) (fun
    (_v170_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v98_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v98_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v170_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v62_leftCase) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (TriplingAllocationArithmetic.natSelector_constant (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v98_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v8_multiplicities _v98_row)
    (TriplingAllocationArithmetic.erasure_pointwise_restore (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position _v8_multiplicities _v98_row))) _v86_row))))) _v46_geometry)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v171_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v172_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v172_row))))) _v171_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v171_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v36_predecessor)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v173_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v174_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v174_row))))) _v173_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v173_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v175_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v176_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v176_row))))) _v175_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v175_row)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v177_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v178_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v178_row))))) _v177_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v179_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v180_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v181_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v181_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v181_row))) _v180_row)
    ((fun (_v182_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v182_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v180_row))) _v179_row) ((fun
    (_v183_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v183_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v179_row))) _v177_row))))) (fun
    (_v184_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v185_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v186_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v186_row))))) _v185_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v185_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor)))) _v184_rewriteNatural))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v187_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v188_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v188_row))))) _v187_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v189_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v190_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v191_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v191_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v191_row))) _v190_row)
    ((fun (_v192_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v192_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v190_row))) _v189_row) ((fun
    (_v193_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v193_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v189_row))) _v187_row))))) (fun
    (_v194_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v194_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v195_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v196_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v196_row))))) _v195_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v197_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v198_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v199_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v199_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v199_row))) _v198_row) ((fun
    (_v200_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v200_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v198_row))) _v197_row) ((fun
    (_v201_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v201_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v197_row))) _v195_row))))))))
    _v61_dividesWithWitness (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v202_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v203_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v203_row))))) _v202_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v202_row)))))
    (CropProductArithmetic.product_pointwise_equal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun
    (_v204_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v205_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v205_row))))) _v204_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v206_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v207_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v208_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v208_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v208_row))) _v207_row)
    ((fun (_v209_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v209_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v207_row))) _v206_row) ((fun
    (_v210_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v210_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v206_row))) _v204_row)))) (fun
    (_v211_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v212_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v212_row))))) _v211_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v211_row)))) (fun (_v213_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v214_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v215_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v216_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v216_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v216_row))) _v215_row) ((fun
    (_v217_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v217_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v215_row))) _v214_row) ((fun
    (_v218_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v218_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v214_row))) _v213_row) (fun
    (_v219_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v220_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v220_row))))) _v213_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v221_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v222_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v223_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v223_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v223_row))) _v222_row) ((fun
    (_v224_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v224_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v222_row))) _v221_row) ((fun
    (_v225_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v225_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v221_row))) _v213_row))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v226_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v226_row))))) _v213_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v219_rewriteNatural)))) rfl (_v8_multiplicities _v213_row) ((fun
    (_v227_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((fun (_v228_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v228_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v228_row))) _v227_row) ((fun
    (_v229_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v229_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row)) (fun
    (_v230_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v231_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v232_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v233_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v233_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v233_row))) _v232_row) ((fun
    (_v234_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v234_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v232_row))) _v231_row) ((fun
    (_v235_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v235_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v231_row))) _v227_row)
    _v230_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v236_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v236_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v236_row))) _v227_row)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v237_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v238_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v239_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v240_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v240_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v240_row))) _v239_row) ((fun
    (_v241_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v241_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v239_row))) _v238_row) ((fun
    (_v242_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v242_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v238_row))) _v227_row)
    _v237_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v243_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v243_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v243_row))) _v227_row)
    ((fun (_v244_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v244_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row)) (fun
    (_v245_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v246_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v247_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v248_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v248_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v248_row))) _v247_row) ((fun
    (_v249_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v249_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v247_row))) _v246_row) ((fun
    (_v250_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v250_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v246_row))) _v227_row)
    _v245_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v251_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v251_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v251_row))) _v227_row) ((fun
    (_v252_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v252_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v253_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v254_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v255_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v256_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v256_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v256_row))) _v255_row) ((fun
    (_v257_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v257_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v255_row))) _v254_row) ((fun
    (_v258_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v258_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v254_row))) _v227_row)
    _v253_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v259_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v259_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row) (fun
    (_v260_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v261_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v261_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v261_row))) _v227_row)
    ((fun (_v262_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v262_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row)) ((fun (_v263_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v263_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v264_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v264_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v264_row))) _v227_row) ((fun
    (_v265_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v265_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row)) _v260_rewriteNatural)))
    rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v227_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v266_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v267_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v267_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row) _v266_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_rightCopies (fun (_v268_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v227_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v227_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v268_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    _v13_rightCopies (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v12_leftCopies _v13_rightCopies) (fun (_v269_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v13_rightCopies _v269_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_rightCopies) (fun (_v270_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v270_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies _v13_rightCopies)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_leftCopies
    _v13_rightCopies _v13_rightCopies (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v12_leftCopies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v13_rightCopies)) _v13_rightCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v13_rightCopies))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (_v8_multiplicities _v7_position) (fun (_v271_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies
    _v13_rightCopies) _v271_rewriteNatural)) (And.left (And.right _v35_midpointData))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v62_leftCase)))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (TriplingAllocationArithmetic.natSelector_constant (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v227_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((fun (_v272_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v272_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v272_row))) _v227_row) ((fun
    (_v273_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v273_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v274_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v274_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v274_row))) _v227_row) ((fun
    (_v275_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v275_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v276_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v276_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v276_row))) _v227_row)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun
    (_v277_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v277_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row) (fun (_v278_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v279_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v279_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v279_row))) _v227_row)
    ((fun (_v280_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v280_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v281_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v281_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v281_row))) _v227_row)
    _v278_rewriteNatural))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v227_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v9_leftEarlier) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v282_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v283_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v283_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row) _v282_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v12_leftCopies (fun (_v284_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v227_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v227_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v284_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    _v12_leftCopies (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v12_leftCopies _v13_rightCopies) (fun (_v285_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v12_leftCopies _v285_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v286_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v286_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies _v13_rightCopies)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v12_leftCopies _v12_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_rightCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v12_leftCopies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v13_rightCopies)) _v12_leftCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v12_leftCopies)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v8_multiplicities _v7_position) (fun (_v287_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies _v13_rightCopies) _v287_rewriteNatural)) (And.left
    (And.right _v35_midpointData)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v62_leftCase))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (TriplingAllocationArithmetic.natSelector_constant
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v227_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v9_leftEarlier) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v288_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v288_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v288_row))) _v227_row)
    ((fun (_v289_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v289_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v290_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v291_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v291_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v291_row))) _v227_row)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v292_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v292_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v292_row))) _v227_row)
    _v290_rewriteNatural))) rfl ((fun (_v293_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v293_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v294_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v294_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row) (fun
    (_v295_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v295_rewriteNatural ((fun (_v296_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v296_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v227_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (fun (_v297_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v298_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v298_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v227_row)
    _v297_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v8_multiplicities _v7_position) (fun
    (_v299_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v227_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v227_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v299_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v62_leftCase) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (TriplingAllocationArithmetic.natSelector_constant (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v227_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v8_multiplicities _v227_row)
    (TriplingAllocationArithmetic.erasure_pointwise_restore (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position _v8_multiplicities _v227_row))) _v213_row))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v300_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v301_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v301_row))))) _v300_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v300_row)))))
    (CropProductArithmetic.product_pointwise_equal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun
    (_v302_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v303_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v303_row))))) _v302_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v304_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v305_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v306_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v306_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v306_row))) _v305_row)
    ((fun (_v307_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v307_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v305_row))) _v304_row) ((fun
    (_v308_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v308_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v304_row))) _v302_row)))) (fun
    (_v309_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v310_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v310_row))))) _v309_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v309_row)))) (fun (_v311_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v312_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v313_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v314_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v314_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v314_row))) _v313_row) ((fun
    (_v315_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v315_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v313_row))) _v312_row) ((fun
    (_v316_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v316_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v312_row))) _v311_row) (fun
    (_v317_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v318_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v318_row))))) _v311_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v319_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v320_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v321_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v321_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v321_row))) _v320_row) ((fun
    (_v322_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v322_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v320_row))) _v319_row) ((fun
    (_v323_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v323_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v319_row))) _v311_row))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v324_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v324_row))))) _v311_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v317_rewriteNatural)))) rfl (_v8_multiplicities _v311_row) ((fun
    (_v325_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((fun (_v326_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v326_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v326_row))) _v325_row) ((fun
    (_v327_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v327_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row)) (fun
    (_v328_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v329_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v330_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v331_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v331_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v331_row))) _v330_row) ((fun
    (_v332_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v332_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v330_row))) _v329_row) ((fun
    (_v333_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v333_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v329_row))) _v325_row)
    _v328_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v334_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v334_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v334_row))) _v325_row)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v335_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v336_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v337_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v338_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v338_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v338_row))) _v337_row) ((fun
    (_v339_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v339_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v337_row))) _v336_row) ((fun
    (_v340_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v340_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v336_row))) _v325_row)
    _v335_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v341_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v341_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v341_row))) _v325_row)
    ((fun (_v342_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v342_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row)) (fun
    (_v343_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v344_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v345_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v346_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v346_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v346_row))) _v345_row) ((fun
    (_v347_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v347_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v345_row))) _v344_row) ((fun
    (_v348_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v348_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v344_row))) _v325_row)
    _v343_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v349_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v349_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v349_row))) _v325_row) ((fun
    (_v350_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v350_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v351_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v352_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v353_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v354_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v354_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v354_row))) _v353_row) ((fun
    (_v355_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v355_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v353_row))) _v352_row) ((fun
    (_v356_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v356_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v352_row))) _v325_row)
    _v351_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v357_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v357_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row) (fun
    (_v358_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v359_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v359_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v359_row))) _v325_row)
    ((fun (_v360_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v360_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row)) ((fun (_v361_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v361_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v362_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v362_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v362_row))) _v325_row) ((fun
    (_v363_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v363_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row)) _v358_rewriteNatural)))
    rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v325_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v364_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v365_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v365_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row) _v364_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_rightCopies (fun (_v366_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v325_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v13_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v325_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) _v366_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    _v13_rightCopies (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v12_leftCopies _v13_rightCopies) (fun (_v367_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v13_rightCopies _v367_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_rightCopies) (fun (_v368_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v368_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies _v13_rightCopies)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_leftCopies
    _v13_rightCopies _v13_rightCopies (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v12_leftCopies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v13_rightCopies)) _v13_rightCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v13_rightCopies))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (_v8_multiplicities _v7_position) (fun (_v369_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies
    _v13_rightCopies) _v369_rewriteNatural)) (And.left (And.right _v35_midpointData))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v62_leftCase)))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (TriplingAllocationArithmetic.natSelector_constant (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v325_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_rightEarlier) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((fun (_v370_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v370_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v370_row))) _v325_row) ((fun
    (_v371_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v371_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v372_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v372_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v372_row))) _v325_row) ((fun
    (_v373_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v373_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v374_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v374_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v374_row))) _v325_row)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun
    (_v375_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v375_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row) (fun (_v376_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v377_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v377_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v377_row))) _v325_row)
    ((fun (_v378_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v378_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v379_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v379_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v379_row))) _v325_row)
    _v376_rewriteNatural))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v325_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v9_leftEarlier) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v380_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v381_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v381_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row) _v380_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v12_leftCopies (fun (_v382_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v325_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v12_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v325_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v9_leftEarlier) _v382_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    _v12_leftCopies (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v12_leftCopies _v13_rightCopies) (fun (_v383_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v12_leftCopies _v383_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v384_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v384_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies _v13_rightCopies)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono _v12_leftCopies _v12_leftCopies
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v13_rightCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v12_leftCopies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE _v13_rightCopies)) _v12_leftCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v12_leftCopies)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v8_multiplicities _v7_position) (fun (_v385_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_leftCopies _v13_rightCopies) _v385_rewriteNatural)) (And.left
    (And.right _v35_midpointData)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v62_leftCase))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (TriplingAllocationArithmetic.natSelector_constant
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v325_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v9_leftEarlier) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v386_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v386_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v386_row))) _v325_row)
    ((fun (_v387_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v387_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v388_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v389_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v389_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v389_row))) _v325_row)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v390_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v390_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v390_row))) _v325_row)
    _v388_rewriteNatural))) rfl ((fun (_v391_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v391_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v392_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v392_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row) (fun
    (_v393_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v393_rewriteNatural ((fun (_v394_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v394_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v325_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (fun (_v395_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v396_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v396_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v325_row)
    _v395_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v8_multiplicities _v7_position) (fun
    (_v397_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v325_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v325_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v397_rewriteNatural rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v62_leftCase) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (TriplingAllocationArithmetic.natSelector_constant (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v325_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (_v8_multiplicities _v325_row)
    (TriplingAllocationArithmetic.erasure_pointwise_restore (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position _v8_multiplicities _v325_row))) _v311_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v398_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v399_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v399_row))))) _v398_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v398_row))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v400_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v401_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v401_row))))) _v400_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v400_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono _v40_resultSide _v40_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v36_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl _v40_resultSide)
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor))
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v36_predecessor)) (fun (_v402_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor) _v402_rewriteNatural))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v403_theCurrentFiniteOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v403_theCurrentFiniteOrdinal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v403_theCurrentFiniteOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v404_thePreviousFiniteOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v405_thePreviousOrdinalIsAtMostItsSuccessor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v404_thePreviousFiniteOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v404_thePreviousFiniteOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v404_thePreviousFiniteOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v404_thePreviousFiniteOrdinal)
    _v405_thePreviousOrdinalIsAtMostItsSuccessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v36_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v37_successorPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v406_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v407_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v407_row))))) _v406_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v406_row))))))))))))

def midpointWithoutResultSideDataAtBlockAtOrder (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type)
    (_v3_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v4_order _v5_steps))
    (_v7_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v8_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v9_allocation : (PrefixAllocation _v5_steps _v1_block (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v8_multiplicities)) (_v10_leftEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v11_rightEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v12_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_leftCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_rightCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v15_wordCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v36_midpointData : (And (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_leftEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v11_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_radius) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position))
    = (PSigma.fst ((PSigma.fst _v6_recipe) _v10_leftEarlier))) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) =
    (PSigma.fst ((PSigma.fst _v6_recipe) _v11_rightEarlier))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier))) _v12_radius)) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))
    _v12_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier))))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier))))))))))))))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_leftCopies _v14_rightCopies) = (_v8_multiplicities _v7_position)) (And
    (_v15_wordCount = (countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position) (fun (_v16_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v17_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v13_leftCopies)) ((fun (_v18_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumElim% ((fun (_v19_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v14_rightCopies)) ((fun (_v20_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier)))))) (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))))) _v13_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier))))) _v14_rightCopies)))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v21_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun
    (_v22_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v21_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v23_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v21_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v21_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v24_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))) => _v13_leftCopies)) ((fun (_v25_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))))) (xmlSumElim% ((fun (_v26_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier))) => _v14_rightCopies)) ((fun (_v27_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier))))))) = _v1_block) ((∀ (_v28_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v28_position)) → (((fun (_v29_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v30_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v29_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v31_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v29_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v29_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v32_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))) => _v13_leftCopies)) ((fun (_v33_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))))) (xmlSumElim% ((fun (_v34_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier))) => _v14_rightCopies)) ((fun (_v35_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier)))))) _v28_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)))))))
    (_v37_predecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v38_successorPosition : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) (_v39_midpointPayoff :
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
    _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v13_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v14_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v15_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v13_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v14_rightCopies))))) (_v40_resultSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v55_dividesWithWitness :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v41_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v42_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v42_row))))) _v41_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v43_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v44_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v45_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v45_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v45_row))) _v44_row) ((fun (_v46_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v46_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier) _v13_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v44_row))) _v43_row) ((fun
    (_v47_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v47_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier) _v14_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v43_row))) _v41_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v48_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v49_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v49_row))))) _v48_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v50_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v51_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v52_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v52_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v52_row))) _v51_row) ((fun (_v53_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v53_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier) _v13_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v51_row))) _v50_row) ((fun
    (_v54_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v54_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier) _v14_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v50_row))) _v48_row))))))))
    (_v56_rightCase : ((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) :
    Prop)) (_v57_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v58_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v59_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v59_row))))) _v58_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v58_row)))))) (fun (_v60_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v61_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v62_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v62_row))))) _v61_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v61_row))))) _v60_rewriteNatural))
    (midpointRoundingPaysTheRequiredSuccessorRate (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v63_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v64_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v64_row))))) _v63_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v63_row))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun
    (_v65_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v66_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v66_row))))) _v65_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v65_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (_v8_multiplicities _v7_position) _v1_block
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v8_multiplicities) (fun (_v67_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v8_multiplicities
    _v7_position) _v67_rewriteNatural)) (theActualCurrentRowMultiplicityFitsTheAllocatedBlockTotal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v8_multiplicities _v7_position) _v1_block (And.left
    _v9_allocation)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v1_block
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v8_multiplicities _v7_position) _v1_block
    (aNonzeroTriplingCountHasAPositiveSuccessor (_v8_multiplicities _v7_position) _v56_rightCase) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v8_multiplicities) (fun (_v68_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v8_multiplicities
    _v7_position) _v68_rewriteNatural)) (theActualCurrentRowMultiplicityFitsTheAllocatedBlockTotal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v8_multiplicities _v7_position) _v1_block (And.left
    _v9_allocation)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))
    (fun (_v69_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v69_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v70_theCurrentFiniteOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v70_theCurrentFiniteOrdinal (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v70_theCurrentFiniteOrdinal)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v71_thePreviousFiniteOrdinal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v72_thePreviousOrdinalIsAtMostItsSuccessor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v71_thePreviousFiniteOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v71_thePreviousFiniteOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE _v71_thePreviousFiniteOrdinal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v71_thePreviousFiniteOrdinal)
    _v72_thePreviousOrdinalIsAtMostItsSuccessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) _v57_leftCase) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v73_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v73_rewriteNatural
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v74_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v74_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v75_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v40_resultSide
    _v75_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))) (fun (_v76_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v76_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v77_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v77_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v15_wordCount))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))
    (fun (_v78_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v78_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))) (fun (_v79_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v79_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v80_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v80_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v15_wordCount))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))))))
    (midpointTransportsThePaidSquareBackToTheLiveRateProducts (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v81_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v82_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v82_row))))) _v81_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v81_row))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v83_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v84_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v84_row))))) _v83_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v83_row))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v85_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v86_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v86_row))))) _v85_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v87_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v88_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v89_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v89_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v89_row))) _v88_row) ((fun (_v90_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v90_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier) _v13_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v88_row))) _v87_row) ((fun
    (_v91_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v91_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier) _v14_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v87_row))) _v85_row)))))
    (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v92_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v93_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v93_row))))) _v92_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v94_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v95_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v96_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v96_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v96_row))) _v95_row) ((fun (_v97_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v97_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier) _v13_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v95_row))) _v94_row) ((fun
    (_v98_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v98_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier) _v14_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v94_row))) _v92_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) _v40_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v7_position)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v7_position)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_rightCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_leftCopies) (And.left (And.right (And.right ((And.left (PSigma.snd _v6_recipe)) _v10_leftEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_rightCopies) (And.left (And.right (And.right ((And.left (PSigma.snd _v6_recipe)) _v11_rightEarlier))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_rightCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (PSigma.snd (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_leftCopies) (And.left (And.right (And.right (And.right ((And.left
    (PSigma.snd _v6_recipe)) _v10_leftEarlier)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_rightCopies) (And.left (And.right (And.right (And.right
    ((And.left (PSigma.snd _v6_recipe)) _v11_rightEarlier))))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v99_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v100_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v100_row))))) _v99_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v99_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_rightCopies))) (fun (_v101_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v102_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v103_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v103_row))))) _v102_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v104_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v105_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v106_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v106_row) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v106_row))) _v105_row)
    ((fun (_v107_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v107_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier) _v13_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v105_row))) _v104_row) ((fun
    (_v108_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v108_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier) _v14_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v104_row))) _v102_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position)))) _v101_rewriteNatural))
    (midpointTheTwoEarlierCopyInsertionsGiveTheExactWeightedProductExchange (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v8_multiplicities (fun (_v109_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v109_row))))) _v7_position _v10_leftEarlier _v11_rightEarlier _v13_leftCopies _v14_rightCopies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v110_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v111_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v111_row))))) _v110_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v110_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_rightCopies))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v112_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v113_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v113_row))))) _v112_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v112_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_rightCopies)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v114_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v115_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v115_row))))) _v114_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v114_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_rightCopies))) (fun (_v116_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v117_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v118_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v118_row))))) _v117_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v119_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun
    (_v120_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add ((fun (_v121_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v121_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v8_multiplicities _v121_row))) _v120_row) ((fun
    (_v122_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v122_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier) _v13_leftCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v120_row))) _v119_row) ((fun
    (_v123_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v123_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier) _v14_rightCopies rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v119_row))) _v117_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position)))) _v116_rewriteNatural))
    (midpointTheTwoEarlierCopyInsertionsGiveTheExactWeightedProductExchange (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v8_multiplicities (fun (_v124_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v124_row))))) _v7_position _v10_leftEarlier _v11_rightEarlier _v13_leftCopies _v14_rightCopies)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v125_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v126_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v126_row))))) _v125_row)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v125_row))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_rightCopies))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v127_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v128_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v128_row))))) _v127_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v127_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_rightCopies)))) _v55_dividesWithWitness (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v15_wordCount (fun (_v129_rewriteNatural :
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
    (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v14_rightCopies)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v129_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v14_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position))))))) (midpointThePublishedCubicPayoffPaysTheExactSquaredRowFactors (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier)))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier)))) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))) (_v8_multiplicities
    _v7_position) _v13_leftCopies _v14_rightCopies _v15_wordCount _v39_midpointPayoff)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (fun (_v130_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v130_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v15_wordCount)))) rfl _v15_wordCount (positiveSideIsSuccessorOfPredecessor _v15_wordCount
    (midpointPublishedWeightedBucketHasAPositiveSelectedCount (_v8_multiplicities _v7_position) _v13_leftCopies _v14_rightCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier))))) _v15_wordCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_rightEarlier)))) (And.left (And.right (And.right ((And.left (PSigma.snd _v6_recipe)) _v10_leftEarlier)))) (And.left
    (And.right (And.right (And.right ((And.left (PSigma.snd _v6_recipe)) _v11_rightEarlier)))))) (And.left (And.right (And.right
    (And.right _v36_midpointData)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v131_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v132_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v132_row))))) _v131_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v131_row)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v133_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v134_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v134_row))))) _v133_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v133_row)))))) (fun (_v135_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v136_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v137_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v137_row))))) _v136_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v136_row)))))) _v135_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun (_v138_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v139_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v140_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v140_row))))) _v139_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v139_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v138_rewriteNatural) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v141_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v142_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v142_row))))) _v141_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v141_row)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v143_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) _v143_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v144_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v144_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finite_orbit_power_addition
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v145_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) _v145_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))) (fun (_v146_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v146_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v147_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v148_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v148_row))))) _v147_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v147_row)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)) (fun (_v149_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v150_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v151_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v151_row))))) _v150_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v150_row))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v149_rewriteNatural))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v152_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v153_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v153_row))))) _v152_row) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v152_row)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v38_successorPosition)))))))

def retainUniformDegrees (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type) (_v3_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_prefix : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_recipe
    : (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v4_order
    _v5_steps)) (_v8_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) (_v9_data
    : (CatalyticPrefixDataAtBlockAtOrder _v1_block _v2_K _v3_ring _v4_order _v5_steps _v6_prefix _v7_recipe _v8_multiplicities)) :
    (MeasuredPrefix _v1_block _v2_K _v3_ring _v4_order _v5_steps _v6_prefix _v7_recipe _v8_multiplicities) :=
  (PSigma.mk (PSigma.fst _v9_data) (PSigma.mk (PSigma.fst (PSigma.snd _v9_data)) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd
    _v9_data))) (PSigma.mk (PSigma.mk (PSigma.fst (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v9_data))))) (PSigma.mk
    (PSigma.fst (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v9_data)))))) (PSigma.mk (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v9_data))))))) (PSigma.mk (PSigma.fst (PSigma.snd (PSigma.snd
    (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v9_data)))))))) (PSigma.mk (fun (_v10_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v9_data)))))))
    => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v1_block)) (PSigma.mk (fun (_v11_unused : Unit) =>
    ((PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v9_data)))))))))
    _v10_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v1_block)))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    _v9_data)))))))))))))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v9_data))))))))

def interpolateMeasuredPredecessor (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type) (_v3_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v4_order _v5_steps))
    (_v7_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v8_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v9_allocation : (PrefixAllocation _v5_steps _v1_block (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v8_multiplicities)) (_v10_leftEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v11_rightEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v12_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v13_leftCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v14_rightCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v15_wordCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v36_midpointData : (And (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_leftEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v11_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_radius) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position))
    = (PSigma.fst ((PSigma.fst _v6_recipe) _v10_leftEarlier))) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) =
    (PSigma.fst ((PSigma.fst _v6_recipe) _v11_rightEarlier))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier))) _v12_radius)) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))
    _v12_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier))))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier))))))))))))))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_leftCopies _v14_rightCopies) = (_v8_multiplicities _v7_position)) (And
    (_v15_wordCount = (countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position) (fun (_v16_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v17_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v13_leftCopies)) ((fun (_v18_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumElim% ((fun (_v19_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v14_rightCopies)) ((fun (_v20_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v16_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v11_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier)))))) (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier))))) _v13_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v11_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v10_leftEarlier))))) _v14_rightCopies)))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v21_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun
    (_v22_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v21_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v23_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v21_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v21_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v24_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))) => _v13_leftCopies)) ((fun (_v25_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))))) (xmlSumElim% ((fun (_v26_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier))) => _v14_rightCopies)) ((fun (_v27_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v21_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier))))))) = _v1_block) ((∀ (_v28_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v28_position)) → (((fun (_v29_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v30_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v29_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v31_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v29_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v29_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v32_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))) => _v13_leftCopies)) ((fun (_v33_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))))) (xmlSumElim% ((fun (_v34_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier))) => _v14_rightCopies)) ((fun (_v35_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v29_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier)))))) _v28_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)))))))
    (_v37_predecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v38_successorPosition : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v37_predecessor)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) (_v46_previousResult : (MeasuredPrefix
    _v1_block _v2_K _v3_ring _v4_order _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v37_predecessor) _v6_recipe (fun (_v39_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun
    (_v40_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v39_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v41_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v39_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v39_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v39_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v42_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v39_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))) => _v13_leftCopies)) ((fun (_v43_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v39_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v39_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_leftEarlier))))) (xmlSumElim% ((fun (_v44_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v39_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier))) => _v14_rightCopies)) ((fun (_v45_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v39_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v39_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v11_rightEarlier)))))))) (_v47_midpointPayoff : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v13_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v14_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v15_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_leftEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v13_leftCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v11_rightEarlier)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v14_rightCopies))))) : (MeasuredPrefix _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v6_recipe _v8_multiplicities) :=
  ((fun (_v48_theAssembledActualMidpointPrefix : (MeasuredPrefix _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v6_recipe _v8_multiplicities)) => _v48_theAssembledActualMidpointPrefix) (PSigma.mk (PSigma.fst (xmlSumRec%
    ((fun (_v56_headMassChoice : (xmlCoproduct% (((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => (PSigma (fun (_v57_theExactMidpointDiagonalSize
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v58_theExactMidpointCatalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (_v8_multiplicities _v7_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v49_leftCase : ((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.mk (PSigma.fst _v46_previousResult) (PSigma.mk (PSigma.fst
    (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult))))))) ((fun (_v50_rightCase :
    ((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumRec%
    ((fun (_v53_headSizeChoice : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v15_wordCount)))))))) => (PSigma (fun (_v54_theExactMidpointDiagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (PSigma (fun (_v55_theExactMidpointCatalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position)))) ((fun (_v51_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position)))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun
    (_v52_rightCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v46_previousResult)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd _v46_previousResult))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))))))))))))) (PSigma.mk (PSigma.fst (PSigma.snd (xmlSumRec% ((fun (_v66_headMassChoice :
    (xmlCoproduct% (((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => (PSigma
    (fun (_v67_theExactMidpointDiagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v68_theExactMidpointCatalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v59_leftCase :
    ((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.mk (PSigma.fst
    _v46_previousResult) (PSigma.mk (PSigma.fst (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v46_previousResult))))))) ((fun (_v60_rightCase : ((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumRec% ((fun (_v63_headSizeChoice :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))))) => (PSigma (fun (_v64_theExactMidpointDiagonalSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v65_theExactMidpointCatalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) ((fun (_v61_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun (_v62_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v46_previousResult)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd _v46_previousResult))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))))))))))))) (PSigma.mk (PSigma.snd (PSigma.snd (xmlSumRec% ((fun (_v76_headMassChoice :
    (xmlCoproduct% (((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => (PSigma
    (fun (_v77_theExactMidpointDiagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v78_theExactMidpointCatalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v69_leftCase :
    ((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.mk (PSigma.fst
    _v46_previousResult) (PSigma.mk (PSigma.fst (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v46_previousResult))))))) ((fun (_v70_rightCase : ((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumRec% ((fun (_v73_headSizeChoice :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))))) => (PSigma (fun (_v74_theExactMidpointDiagonalSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v75_theExactMidpointCatalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) ((fun (_v71_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun (_v72_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v46_previousResult)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd _v46_previousResult))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))))))))))))) (xmlSumRec% ((fun (_v130_theActualMassCaseForTheOutputCertificate :
    (xmlCoproduct% (((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => (PSigma
    (fun (_v161_geometry : (MeasuredGeometry _v1_block _v2_K _v3_ring (PSigma.fst _v4_order) _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (PSigma.fst (xmlSumRec% ((fun (_v138_headMassChoice : (xmlCoproduct% (((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => (PSigma (fun (_v139_theExactMidpointDiagonalSize
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v140_theExactMidpointCatalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))))
    (_v130_theActualMassCaseForTheOutputCertificate) ((fun (_v131_leftCase : ((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.mk (PSigma.fst _v46_previousResult) (PSigma.mk (PSigma.fst
    (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult))))))) ((fun (_v132_rightCase :
    ((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumRec%
    ((fun (_v135_headSizeChoice : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v15_wordCount)))))))) => (PSigma (fun (_v136_theExactMidpointDiagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (PSigma (fun (_v137_theExactMidpointCatalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position)))) ((fun (_v133_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position)))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun
    (_v134_rightCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v46_previousResult)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd _v46_previousResult))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))))))))))))) (PSigma.fst (PSigma.snd (xmlSumRec% ((fun (_v148_headMassChoice :
    (xmlCoproduct% (((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => (PSigma
    (fun (_v149_theExactMidpointDiagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v150_theExactMidpointCatalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))) (_v130_theActualMassCaseForTheOutputCertificate) ((fun (_v141_leftCase
    : ((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.mk (PSigma.fst
    _v46_previousResult) (PSigma.mk (PSigma.fst (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v46_previousResult))))))) ((fun (_v142_rightCase : ((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumRec% ((fun (_v145_headSizeChoice :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))))) => (PSigma (fun (_v146_theExactMidpointDiagonalSize
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v147_theExactMidpointCatalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) ((fun (_v143_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun (_v144_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v46_previousResult)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd _v46_previousResult))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))))))))))))) (PSigma.snd (PSigma.snd (xmlSumRec% ((fun (_v158_headMassChoice :
    (xmlCoproduct% (((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => (PSigma
    (fun (_v159_theExactMidpointDiagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v160_theExactMidpointCatalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))) (_v130_theActualMassCaseForTheOutputCertificate) ((fun (_v151_leftCase
    : ((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.mk (PSigma.fst
    _v46_previousResult) (PSigma.mk (PSigma.fst (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v46_previousResult))))))) ((fun (_v152_rightCase : ((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumRec% ((fun (_v155_headSizeChoice :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))))) => (PSigma (fun (_v156_theExactMidpointDiagonalSize
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v157_theExactMidpointCatalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) ((fun (_v153_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun (_v154_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v46_previousResult)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd _v46_previousResult))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))))))))))))) (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) _v8_multiplicities))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v162_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v162_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v162_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (xmlSumRec% ((fun (_v170_headMassChoice :
    (xmlCoproduct% (((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => (PSigma
    (fun (_v171_theExactMidpointDiagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v172_theExactMidpointCatalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))) (_v130_theActualMassCaseForTheOutputCertificate) ((fun (_v163_leftCase
    : ((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.mk (PSigma.fst
    _v46_previousResult) (PSigma.mk (PSigma.fst (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v46_previousResult))))))) ((fun (_v164_rightCase : ((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumRec% ((fun (_v167_headSizeChoice :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))))) => (PSigma (fun (_v168_theExactMidpointDiagonalSize
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v169_theExactMidpointCatalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))))
    ((triplingNaturalCutIsAnExecutableDecision (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) ((fun (_v165_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun (_v166_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v46_previousResult)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd _v46_previousResult))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v173_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v173_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v173_position))))))))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (_v8_multiplicities _v7_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v79_leftCase :
    ((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.snd (PSigma.snd
    (PSigma.snd ((fun (_v80_theOriginalMidpointCaseHasItsExactDependentPrefixType : (MeasuredPrefix _v1_block _v2_K _v3_ring
    _v4_order _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v6_recipe _v8_multiplicities)) =>
    _v80_theOriginalMidpointCaseHasItsExactDependentPrefixType) (measuredMidpointWithoutCopies _v1_block _v2_K _v3_ring _v4_order
    _v5_steps _v6_recipe _v7_position _v8_multiplicities _v10_leftEarlier _v11_rightEarlier _v12_radius _v13_leftCopies
    _v14_rightCopies _v15_wordCount _v36_midpointData _v37_predecessor _v38_successorPosition (PSigma.fst _v46_previousResult)
    (PSigma.fst (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult))) (PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd _v46_previousResult)))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v46_previousResult)))) _v79_leftCase))))))) ((fun (_v81_rightCase : ((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumRec% ((fun
    (_v86_theActualSideCaseForTheOutputCertificate : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v15_wordCount)))))))) => (PSigma (fun (_v117_geometry : (MeasuredGeometry _v1_block _v2_K _v3_ring (PSigma.fst _v4_order)
    _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) (PSigma.fst (xmlSumRec% ((fun (_v94_headMassChoice : (xmlCoproduct% (((_v8_multiplicities
    _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => (PSigma (fun (_v95_theExactMidpointDiagonalSize
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v96_theExactMidpointCatalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))) ((xmlSumInr%
    (((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (((((_v8_multiplicities
    _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) (_v81_rightCase))) ((fun
    (_v87_leftCase : ((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.mk
    (PSigma.fst _v46_previousResult) (PSigma.mk (PSigma.fst (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v46_previousResult))))))) ((fun (_v88_rightCase : ((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumRec% ((fun (_v91_headSizeChoice :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))))) => (PSigma (fun (_v92_theExactMidpointDiagonalSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v93_theExactMidpointCatalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))))
    (_v86_theActualSideCaseForTheOutputCertificate) ((fun (_v89_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun (_v90_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v46_previousResult)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd _v46_previousResult))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))))))))))))) (PSigma.fst (PSigma.snd (xmlSumRec% ((fun (_v104_headMassChoice :
    (xmlCoproduct% (((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => (PSigma
    (fun (_v105_theExactMidpointDiagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v106_theExactMidpointCatalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))) ((xmlSumInr% (((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) (_v81_rightCase))) ((fun (_v97_leftCase :
    ((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.mk (PSigma.fst
    _v46_previousResult) (PSigma.mk (PSigma.fst (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v46_previousResult))))))) ((fun (_v98_rightCase : ((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumRec% ((fun (_v101_headSizeChoice :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))))) => (PSigma (fun (_v102_theExactMidpointDiagonalSize
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v103_theExactMidpointCatalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))))
    (_v86_theActualSideCaseForTheOutputCertificate) ((fun (_v99_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun (_v100_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v46_previousResult)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd _v46_previousResult))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))))))))))))) (PSigma.snd (PSigma.snd (xmlSumRec% ((fun (_v114_headMassChoice :
    (xmlCoproduct% (((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => (PSigma
    (fun (_v115_theExactMidpointDiagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v116_theExactMidpointCatalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))) ((xmlSumInr% (((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) (_v81_rightCase))) ((fun (_v107_leftCase :
    ((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.mk (PSigma.fst
    _v46_previousResult) (PSigma.mk (PSigma.fst (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v46_previousResult))))))) ((fun (_v108_rightCase : ((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumRec% ((fun (_v111_headSizeChoice :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))))) => (PSigma (fun (_v112_theExactMidpointDiagonalSize
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v113_theExactMidpointCatalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))))
    (_v86_theActualSideCaseForTheOutputCertificate) ((fun (_v109_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun (_v110_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v46_previousResult)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd _v46_previousResult))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))))))))))))) (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) _v8_multiplicities))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v118_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v118_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v118_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (xmlSumRec% ((fun (_v126_headMassChoice :
    (xmlCoproduct% (((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (((((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)))) => (PSigma
    (fun (_v127_theExactMidpointDiagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun
    (_v128_theExactMidpointCatalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat)))))) ((xmlSumInr% (((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) (_v81_rightCase))) ((fun (_v119_leftCase :
    ((_v8_multiplicities _v7_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.mk (PSigma.fst
    _v46_previousResult) (PSigma.mk (PSigma.fst (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd
    _v46_previousResult))))))) ((fun (_v120_rightCase : ((((_v8_multiplicities _v7_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumRec% ((fun (_v123_headSizeChoice :
    (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))))) => (PSigma (fun (_v124_theExactMidpointDiagonalSize
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v125_theExactMidpointCatalystSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat))))))
    (_v86_theActualSideCaseForTheOutputCertificate) ((fun (_v121_leftCase : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd _v46_previousResult))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position)))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun (_v122_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v46_previousResult)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd _v46_previousResult))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v8_multiplicities _v7_position))))))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v129_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v129_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v129_position))))))))))) ((triplingNaturalCutIsAnExecutableDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position)))) ((fun (_v82_leftCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position)))) => (PSigma.snd (PSigma.snd
    (PSigma.snd ((fun (_v83_theOriginalMidpointCaseHasItsExactDependentPrefixType : (MeasuredPrefix _v1_block _v2_K _v3_ring
    _v4_order _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v6_recipe _v8_multiplicities)) =>
    _v83_theOriginalMidpointCaseHasItsExactDependentPrefixType) (retainUniformDegrees _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v6_recipe _v8_multiplicities (midpointWithoutResultSideDataAtBlockAtOrder _v1_block _v2_K _v3_ring _v4_order
    _v5_steps _v6_recipe _v7_position _v8_multiplicities _v9_allocation _v10_leftEarlier _v11_rightEarlier _v12_radius
    _v13_leftCopies _v14_rightCopies _v15_wordCount _v36_midpointData _v37_predecessor _v38_successorPosition _v47_midpointPayoff
    (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v46_previousResult)))) _v81_rightCase _v82_leftCase)))))))) ((fun (_v84_rightCase :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v15_wordCount)))))) => (PSigma.snd (PSigma.snd (PSigma.snd ((fun
    (_v85_theOriginalMidpointCaseHasItsExactDependentPrefixType : (MeasuredPrefix _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v6_recipe _v8_multiplicities)) => _v85_theOriginalMidpointCaseHasItsExactDependentPrefixType)
    (measuredMidpointWithSide _v1_block _v2_K _v3_ring _v4_order _v5_steps _v6_recipe _v7_position _v8_multiplicities
    _v9_allocation _v10_leftEarlier _v11_rightEarlier _v12_radius _v13_leftCopies _v14_rightCopies _v15_wordCount
    _v36_midpointData _v37_predecessor _v38_successorPosition _v47_midpointPayoff (PSigma.fst _v46_previousResult) (PSigma.fst
    (PSigma.snd _v46_previousResult)) (PSigma.fst (PSigma.snd (PSigma.snd _v46_previousResult))) (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd _v46_previousResult)))) (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v46_previousResult))))
    _v81_rightCase _v84_rightCase)))))))))))))))

def interpolateMeasuredPrefix (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type) (_v3_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v4_order _v5_steps))
    (_v7_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v8_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v9_allocation : (PrefixAllocation _v5_steps _v1_block (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v8_multiplicities)) (_v12_earlier : (∀
    (_v10_earlierPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_earlierPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) → (∀ (_v11_multiplicities :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), ((PrefixAllocation _v5_steps _v1_block
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_earlierPosition) _v11_multiplicities) → (MeasuredPrefix _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_earlierPosition) _v6_recipe _v11_multiplicities)))))) (_v13_midpoint : (MidpointAllocationDataAtBlockAtOrder _v1_block
    _v4_order _v5_steps _v6_recipe _v7_position _v8_multiplicities)) : (MeasuredPrefix _v1_block _v2_K _v3_ring _v4_order
    _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position) _v6_recipe _v8_multiplicities) :=
  ((fun (_v40_leftEarlierWithEvidence : (PSigma (fun (_v14_leftEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma (fun (_v15_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma (fun (_v16_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v17_leftCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v18_rightCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v19_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_leftEarlier) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v15_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v16_radius) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position))
    = (PSigma.fst ((PSigma.fst _v6_recipe) _v14_leftEarlier))) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) =
    (PSigma.fst ((PSigma.fst _v6_recipe) _v15_rightEarlier))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v14_leftEarlier))) _v16_radius)) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v15_rightEarlier))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))
    _v16_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v14_leftEarlier))))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v15_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v14_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v15_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v15_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v14_leftEarlier))))))))))))))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v17_leftCopies _v18_rightCopies) = (_v8_multiplicities _v7_position)) (And
    (_v19_wordCount = (countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position) (fun (_v20_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v21_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v20_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v17_leftCopies)) ((fun (_v22_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v20_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumElim% ((fun (_v23_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v20_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v18_rightCopies)) ((fun (_v24_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v20_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v20_symbol)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v20_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v14_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v15_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v15_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v14_leftEarlier)))))) (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v14_leftEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v15_rightEarlier))))) _v17_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v15_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v14_leftEarlier))))) _v18_rightCopies)))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v25_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun
    (_v26_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v25_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v27_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v25_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v25_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v25_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v28_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v25_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_leftEarlier))) => _v17_leftCopies)) ((fun (_v29_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v25_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v25_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_leftEarlier))))) (xmlSumElim% ((fun (_v30_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v25_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v15_rightEarlier))) => _v18_rightCopies)) ((fun (_v31_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v25_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v15_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v25_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v15_rightEarlier))))))) = _v1_block) ((∀ (_v32_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v32_position)) → (((fun (_v33_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v34_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v33_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v35_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v33_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v33_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v33_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v36_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v33_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_leftEarlier))) => _v17_leftCopies)) ((fun (_v37_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v33_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_leftEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v33_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_leftEarlier))))) (xmlSumElim% ((fun (_v38_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v33_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v15_rightEarlier))) => _v18_rightCopies)) ((fun (_v39_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v33_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v15_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v33_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v15_rightEarlier)))))) _v32_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) :
    Prop))))))))))))))))))) => ((fun (_v66_rightEarlierWithEvidence : (PSigma (fun (_v41_rightEarlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma (fun (_v42_radius : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v43_leftCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v44_rightCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v45_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v41_rightEarlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v42_radius) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position))
    = (PSigma.fst ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence)))) (And ((PSigma.fst ((PSigma.fst _v6_recipe)
    _v7_position)) = (PSigma.fst ((PSigma.fst _v6_recipe) _v41_rightEarlier))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst
    _v6_recipe) _v7_position))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst
    _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence)))) _v42_radius)) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v41_rightEarlier))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))) _v42_radius)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence)))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v41_rightEarlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v41_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v41_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence)))))))))))))))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v43_leftCopies
    _v44_rightCopies) = (_v8_multiplicities _v7_position)) (And (_v45_wordCount = (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v7_position) (fun (_v46_symbol :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v47_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v46_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => _v43_leftCopies)) ((fun (_v48_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v46_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v49_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v46_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v44_rightCopies)) ((fun (_v50_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v46_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v46_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v46_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v41_rightEarlier)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v41_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence))))))) (_v8_multiplicities _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v45_wordCount
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) _v41_rightEarlier))))) _v43_leftCopies)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v41_rightEarlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence)))))) _v44_rightCopies)))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v51_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun
    (_v52_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v51_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v53_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v51_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v51_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v51_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v54_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v51_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => _v43_leftCopies)) ((fun (_v55_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v51_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v51_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v56_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v51_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v41_rightEarlier))) => _v44_rightCopies)) ((fun (_v57_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v51_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v41_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v51_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v41_rightEarlier))))))) = _v1_block) ((∀ (_v58_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v58_position)) → (((fun (_v59_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v60_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v59_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v61_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v59_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v59_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v59_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v62_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v59_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => _v43_leftCopies)) ((fun (_v63_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v59_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v59_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v64_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v59_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v41_rightEarlier))) => _v44_rightCopies)) ((fun (_v65_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v59_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v41_rightEarlier)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v59_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v41_rightEarlier)))))) _v58_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) :
    Prop))))))))))))))))) => ((fun (_v91_radiusWithEvidence : (PSigma (fun (_v67_radius :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v68_leftCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v69_rightCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v70_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v67_radius) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position))
    = (PSigma.fst ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence)))) (And ((PSigma.fst ((PSigma.fst _v6_recipe)
    _v7_position)) = (PSigma.fst ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence)))) (And ((PSigma.fst
    (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence)))) _v67_radius)) (And ((PSigma.fst (PSigma.snd
    ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))) _v67_radius))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))))
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))) (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence)))))))))))))))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v68_leftCopies
    _v69_rightCopies) = (_v8_multiplicities _v7_position)) (And (_v70_wordCount = (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v7_position) (fun (_v71_symbol :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v72_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v71_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => _v68_leftCopies)) ((fun (_v73_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v71_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v74_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v71_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v69_rightCopies)) ((fun (_v75_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v71_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v71_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v71_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v70_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence)))))) _v68_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence)))))) _v69_rightCopies)))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun
    (_v76_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (xmlSumElim% ((fun (_v77_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v76_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v78_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v76_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v76_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v76_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v79_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v76_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => _v68_leftCopies)) ((fun (_v80_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v76_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v76_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v81_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v76_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence)))) => _v69_rightCopies)) ((fun (_v82_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v76_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v76_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence)))))))) = _v1_block) ((∀ (_v83_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v83_position)) → (((fun (_v84_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v85_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v84_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v86_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v84_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities _v84_position)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v84_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (xmlSumElim% ((fun (_v87_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v84_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => _v68_leftCopies)) ((fun (_v88_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v84_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v84_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v89_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v84_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence)))) => _v69_rightCopies)) ((fun (_v90_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v84_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v84_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence))))))) _v83_position) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop))))))))))))))) => ((fun (_v115_leftCopiesWithEvidence
    : (PSigma (fun (_v92_leftCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v93_rightCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v94_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v91_radiusWithEvidence)) (And ((PSigma.fst ((PSigma.fst
    _v6_recipe) _v7_position)) = (PSigma.fst ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence)))) (And
    ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) = (PSigma.fst ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence)))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence)))) (PSigma.fst _v91_radiusWithEvidence))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    (PSigma.fst _v66_rightEarlierWithEvidence)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    ((PSigma.fst _v6_recipe) _v7_position))) (PSigma.fst _v91_radiusWithEvidence)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))))
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))) (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence)))))))))))))))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v92_leftCopies
    _v93_rightCopies) = (_v8_multiplicities _v7_position)) (And (_v94_wordCount = (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v7_position) (fun (_v95_symbol :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v96_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v95_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => _v92_leftCopies)) ((fun (_v97_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v95_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v98_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v95_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v93_rightCopies)) ((fun (_v99_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v95_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v95_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v95_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v94_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence)))))) _v92_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence)))))) _v93_rightCopies)))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun
    (_v100_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (xmlSumElim% ((fun (_v101_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v100_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v102_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v100_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities
    _v100_position))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v100_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)))) (xmlSumElim% ((fun (_v103_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v100_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => _v92_leftCopies)) ((fun (_v104_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v100_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v100_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v105_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v100_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence)))) =>
    _v93_rightCopies)) ((fun (_v106_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v100_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v100_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence)))))))) = _v1_block) ((∀ (_v107_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v107_position)) → (((fun (_v108_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v109_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v108_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v110_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v108_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities
    _v108_position))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v108_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)))) (xmlSumElim% ((fun (_v111_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v108_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => _v92_leftCopies)) ((fun (_v112_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v108_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v108_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v113_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v108_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence)))) =>
    _v93_rightCopies)) ((fun (_v114_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v108_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v108_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))))))) _v107_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :
    Prop)) : Prop))))))))))))) => ((fun (_v138_rightCopiesWithEvidence : (PSigma (fun (_v116_rightCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v117_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v91_radiusWithEvidence)) (And ((PSigma.fst ((PSigma.fst
    _v6_recipe) _v7_position)) = (PSigma.fst ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence)))) (And
    ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) = (PSigma.fst ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence)))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence)))) (PSigma.fst _v91_radiusWithEvidence))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    (PSigma.fst _v66_rightEarlierWithEvidence)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    ((PSigma.fst _v6_recipe) _v7_position))) (PSigma.fst _v91_radiusWithEvidence)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))))
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))) (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence)))))))))))))))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    _v115_leftCopiesWithEvidence) _v116_rightCopies) = (_v8_multiplicities _v7_position)) (And (_v117_wordCount = (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v7_position) (fun (_v118_symbol :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v119_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v118_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.fst _v115_leftCopiesWithEvidence))) ((fun (_v120_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v118_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumElim% ((fun (_v121_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v118_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v116_rightCopies)) ((fun (_v122_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v118_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v118_symbol)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v118_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v117_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))) (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence)))))) (PSigma.fst
    _v115_leftCopiesWithEvidence))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence)))))) _v116_rightCopies)))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v123_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun
    (_v124_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v123_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v125_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v123_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities
    _v123_position))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v123_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)))) (xmlSumElim% ((fun (_v126_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v123_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => (PSigma.fst _v115_leftCopiesWithEvidence))) ((fun (_v127_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v123_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v123_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v128_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v123_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence)))) =>
    _v116_rightCopies)) ((fun (_v129_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v123_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v123_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence)))))))) = _v1_block) ((∀ (_v130_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v130_position)) → (((fun (_v131_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v132_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v131_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v133_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v131_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities
    _v131_position))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v131_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)))) (xmlSumElim% ((fun (_v134_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v131_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => (PSigma.fst _v115_leftCopiesWithEvidence))) ((fun (_v135_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v131_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v131_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v136_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v131_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence)))) =>
    _v116_rightCopies)) ((fun (_v137_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v131_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v131_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))))))) _v130_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :
    Prop)) : Prop))))))))))) => ((fun (_v160_wordCountWithEvidence : (PSigma (fun (_v139_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v91_radiusWithEvidence)) (And ((PSigma.fst ((PSigma.fst
    _v6_recipe) _v7_position)) = (PSigma.fst ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence)))) (And
    ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) = (PSigma.fst ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence)))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence)))) (PSigma.fst _v91_radiusWithEvidence))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    (PSigma.fst _v66_rightEarlierWithEvidence)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst (PSigma.snd
    ((PSigma.fst _v6_recipe) _v7_position))) (PSigma.fst _v91_radiusWithEvidence)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))))
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))) (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence)))))))))))))))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    _v115_leftCopiesWithEvidence) (PSigma.fst _v138_rightCopiesWithEvidence)) = (_v8_multiplicities _v7_position)) (And
    (_v139_wordCount = (countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v7_position) (fun (_v140_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v141_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v140_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.fst _v115_leftCopiesWithEvidence))) ((fun (_v142_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v140_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumElim% ((fun (_v143_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v140_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (PSigma.fst
    _v138_rightCopiesWithEvidence))) ((fun (_v144_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v140_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v140_symbol)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v140_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))))) (_v8_multiplicities _v7_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v8_multiplicities
    _v7_position)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v139_wordCount (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))) (PSigma.snd
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence)))))) (PSigma.fst
    _v115_leftCopiesWithEvidence))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst
    _v40_leftEarlierWithEvidence)))))) (PSigma.fst _v138_rightCopiesWithEvidence))))) (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun
    (_v145_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (xmlSumElim% ((fun (_v146_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v145_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v147_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v145_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities
    _v145_position))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v145_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)))) (xmlSumElim% ((fun (_v148_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v145_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => (PSigma.fst _v115_leftCopiesWithEvidence))) ((fun (_v149_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v145_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v145_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v150_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v145_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence)))) => (PSigma.fst
    _v138_rightCopiesWithEvidence))) ((fun (_v151_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v145_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v145_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence)))))))) = _v1_block) ((∀ (_v152_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v152_position)) → (((fun (_v153_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v154_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v153_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v155_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v153_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities
    _v153_position))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v153_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)))) (xmlSumElim% ((fun (_v156_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v153_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => (PSigma.fst _v115_leftCopiesWithEvidence))) ((fun (_v157_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v153_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v153_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v158_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v153_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence)))) => (PSigma.fst
    _v138_rightCopiesWithEvidence))) ((fun (_v159_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v153_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v153_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))))))) _v152_position) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :
    Prop)) : Prop))))))))) => ((fun (_v170_predecessorWithEvidence : (PSigma (fun (_v161_predecessor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v161_predecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v161_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) ((∀ (_v162_laterPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v161_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v162_laterPosition)) → (((fun (_v163_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun
    (_v164_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v163_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v165_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v163_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities
    _v163_position))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v163_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)))) (xmlSumElim% ((fun (_v166_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v163_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => (PSigma.fst _v115_leftCopiesWithEvidence))) ((fun (_v167_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v163_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v163_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v168_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v163_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence)))) => (PSigma.fst
    _v138_rightCopiesWithEvidence))) ((fun (_v169_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v163_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v163_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))))))) _v162_laterPosition) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)))))) => (interpolateMeasuredPredecessor _v1_block
    _v2_K _v3_ring _v4_order _v5_steps _v6_recipe _v7_position _v8_multiplicities _v9_allocation (PSigma.fst
    _v40_leftEarlierWithEvidence) (PSigma.fst _v66_rightEarlierWithEvidence) (PSigma.fst _v91_radiusWithEvidence) (PSigma.fst
    _v115_leftCopiesWithEvidence) (PSigma.fst _v138_rightCopiesWithEvidence) (PSigma.fst _v160_wordCountWithEvidence) (PSigma.snd
    _v160_wordCountWithEvidence) (PSigma.fst _v170_predecessorWithEvidence) (And.left (PSigma.snd _v170_predecessorWithEvidence))
    (_v12_earlier (PSigma.fst _v170_predecessorWithEvidence) (And.left (And.right (PSigma.snd _v170_predecessorWithEvidence)))
    (fun (_v171_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v172_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v171_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v173_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v171_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities
    _v171_position))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v171_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)))) (xmlSumElim% ((fun (_v174_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v171_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => (PSigma.fst _v115_leftCopiesWithEvidence))) ((fun (_v175_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v171_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v171_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v176_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v171_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence)))) => (PSigma.fst
    _v138_rightCopiesWithEvidence))) ((fun (_v177_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v171_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v171_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))))))) (And.intro (And.left (And.right (And.right (And.right (And.right (PSigma.snd
    _v160_wordCountWithEvidence)))))) (And.right (And.right (PSigma.snd _v170_predecessorWithEvidence)))))
    (MidpointPayoff.midpointPayoff (_v8_multiplicities _v7_position) (PSigma.fst _v115_leftCopiesWithEvidence) (PSigma.fst
    _v138_rightCopiesWithEvidence) (PSigma.fst _v160_wordCountWithEvidence) (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v7_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))) (PSigma.snd (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) (PSigma.fst _v40_leftEarlierWithEvidence))))) (PSigma.fst (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) (PSigma.fst _v66_rightEarlierWithEvidence))))) (And.left (And.right (And.right (And.right ((And.left (PSigma.snd
    _v6_recipe)) (PSigma.fst _v40_leftEarlierWithEvidence)))))) (And.left (And.right (And.right (And.right ((And.left (PSigma.snd
    _v6_recipe)) (PSigma.fst _v66_rightEarlierWithEvidence)))))) (And.left (And.right (PSigma.snd _v160_wordCountWithEvidence)))
    (And.right (And.right (And.right (And.right (And.right (And.right (And.right (And.left (PSigma.snd
    _v160_wordCountWithEvidence))))))))) (And.left (And.right (And.right (And.right (PSigma.snd
    _v160_wordCountWithEvidence)))))))) (MidpointPredecessor.finitePredecessorSupportData _v5_steps _v7_position (fun
    (_v178_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (xmlSumElim% ((fun (_v179_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v178_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position))) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v180_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v178_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) → False) : Prop)) => (_v8_multiplicities
    _v178_position))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v178_position) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position)))) (xmlSumElim% ((fun (_v181_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v178_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) => (PSigma.fst _v115_leftCopiesWithEvidence))) ((fun (_v182_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v178_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v178_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))))) (xmlSumElim% ((fun (_v183_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v178_position) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v66_rightEarlierWithEvidence)))) => (PSigma.fst
    _v138_rightCopiesWithEvidence))) ((fun (_v184_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v178_position) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v178_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v66_rightEarlierWithEvidence))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v40_leftEarlierWithEvidence)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v40_leftEarlierWithEvidence)))) (And.left (And.left (PSigma.snd _v160_wordCountWithEvidence)))) (And.right
    (And.right (And.right (And.right (And.right (PSigma.snd _v160_wordCountWithEvidence))))))))) (PSigma.snd
    _v138_rightCopiesWithEvidence))) (PSigma.snd _v115_leftCopiesWithEvidence))) (PSigma.snd _v91_radiusWithEvidence)))
    (PSigma.snd _v66_rightEarlierWithEvidence))) (PSigma.snd _v40_leftEarlierWithEvidence))) _v13_midpoint)

def restrictMeasuredPrefix (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type) (_v3_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v4_order _v5_steps))
    (_v7_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v8_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v9_allocation : (PrefixAllocation _v5_steps _v1_block (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v8_multiplicities)) (_v10_donor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v11_donorEarlier : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_donor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v7_position))) (_v12_rowRestriction :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v2_K _v3_ring
    (packedBalancedRow _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((PSigma.fst _v6_recipe)
    _v7_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (packedBalancedRow _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    ((PSigma.fst _v6_recipe) _v10_donor))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((PSigma.fst
    _v6_recipe) _v10_donor))))))) (_v13_ratioBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_donor)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v10_donor))))
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))))))) (_v14_predecessor :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v15_successorPosition : ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position))) (_v16_previousResult : (MeasuredPrefix
    _v1_block _v2_K _v3_ring _v4_order _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor) _v6_recipe (moveRowCopies _v5_steps
    _v7_position _v10_donor _v8_multiplicities))) : (MeasuredPrefix _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v6_recipe _v8_multiplicities) :=
  ((fun (_v23_diagonalSizeWithEvidence : (PSigma (fun (_v17_diagonalSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (PSigma (fun (_v18_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v19_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v20_geometry : (MeasuredGeometry _v1_block _v2_K _v3_ring
    (PSigma.fst _v4_order) _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor) _v17_diagonalSize _v18_catalystSide
    _v19_resultSide (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v6_recipe) (moveRowCopies _v5_steps _v7_position _v10_donor _v8_multiplicities)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v21_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v21_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v21_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v22_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v22_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v22_position)))))))))))))))) => ((fun (_v29_catalystSideWithEvidence :
    (PSigma (fun (_v24_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v25_resultSide :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v26_geometry : (MeasuredGeometry _v1_block _v2_K _v3_ring
    (PSigma.fst _v4_order) _v5_steps (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor) (PSigma.fst _v23_diagonalSizeWithEvidence)
    _v24_catalystSide _v25_resultSide (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) (moveRowCopies _v5_steps
    _v7_position _v10_donor _v8_multiplicities)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v27_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v27_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v27_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v25_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v28_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v28_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v28_position)))))))))))))) => ((fun (_v34_resultSideWithEvidence :
    (PSigma (fun (_v30_resultSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v31_geometry :
    (MeasuredGeometry _v1_block _v2_K _v3_ring (PSigma.fst _v4_order) _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor) (PSigma.fst _v23_diagonalSizeWithEvidence) (PSigma.fst _v29_catalystSideWithEvidence) _v30_resultSide
    (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) (moveRowCopies _v5_steps _v7_position _v10_donor _v8_multiplicities)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v32_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v32_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v32_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v30_resultSide (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v33_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v33_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v33_position)))))))))))) => ((fun (_v38_geometryWithEvidence : (PSigma
    (fun (_v35_geometry : (MeasuredGeometry _v1_block _v2_K _v3_ring (PSigma.fst _v4_order) _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor) (PSigma.fst _v23_diagonalSizeWithEvidence) (PSigma.fst _v29_catalystSideWithEvidence) (PSigma.fst
    _v34_resultSideWithEvidence) (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (PSigma.fst _v6_recipe) (moveRowCopies _v5_steps _v7_position _v10_donor _v8_multiplicities)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v36_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v36_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v36_position))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v34_resultSideWithEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v37_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v37_position)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v37_position)))))))))) => (PSigma.mk (PSigma.fst
    _v23_diagonalSizeWithEvidence) (PSigma.mk (PSigma.fst _v29_catalystSideWithEvidence) (PSigma.mk (PSigma.fst
    _v34_resultSideWithEvidence) (PSigma.mk (pullBackMeasuredGeometry _v1_block _v2_K _v3_ring (PSigma.fst _v4_order) _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) (PSigma.fst _v23_diagonalSizeWithEvidence)
    (PSigma.fst _v29_catalystSideWithEvidence) (PSigma.fst _v34_resultSideWithEvidence) (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) (moveRowCopies _v5_steps
    _v7_position _v10_donor _v8_multiplicities)) (mixedPackedConvolutions _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) _v8_multiplicities) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor)) (fun (_v39_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor) _v39_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v15_successorPosition) (liftActualRowMovementUnderThePrefixAndCatalyst _v2_K _v3_ring (mixedPackedConvolutions
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) _v8_multiplicities)
    (mixedPackedConvolutions _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst
    _v6_recipe) (moveRowCopies _v5_steps _v7_position _v10_donor _v8_multiplicities))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) (PSigma.fst _v23_diagonalSizeWithEvidence)
    (PSigma.fst _v29_catalystSideWithEvidence) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor)) (fun (_v40_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor) _v40_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v15_successorPosition) (moveMixedCopiesAlongAnActualRowRestriction _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (PSigma.fst _v6_recipe) _v8_multiplicities _v7_position
    _v10_donor _v12_rowRestriction (moveRowCopies _v5_steps _v7_position _v10_donor _v8_multiplicities) (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    rfl))) (PSigma.fst _v38_geometryWithEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v42_productPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v43_weightPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v43_weightPosition))))) _v42_productPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v42_productPosition))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v34_resultSideWithEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun
    (_v44_productPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v45_weightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v45_weightPosition))))) _v44_productPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v44_productPosition))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v34_resultSideWithEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v46_productPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v47_weightPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v47_weightPosition))))) _v46_productPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v46_productPosition)))))) (CropPayoffArithmetic.cropSchedulePayoff
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor _v8_multiplicities (fun
    (_v48_weightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v48_weightPosition))))) (fun (_v49_weightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v49_weightPosition))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v34_resultSideWithEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor)))) (And.left (And.right (And.right
    ((And.left (PSigma.snd _v6_recipe)) _v10_donor)))) (And.left (And.right (And.right (And.right ((And.left (PSigma.snd
    _v6_recipe)) _v10_donor))))) _v13_ratioBound (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v50_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v50_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v50_index))))) (fun (_v51_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v52_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v52_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor
    _v8_multiplicities) _v52_index))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v34_resultSideWithEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor)))) _v51_rewriteNatural))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v53_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v53_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v53_index))))) (fun (_v54_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v54_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst
    _v34_resultSideWithEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor)))) (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v55_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v55_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v55_index)))))))) (PSigma.snd _v38_geometryWithEvidence)
    (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v56_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v56_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor
    _v8_multiplicities) _v56_index))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v57_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v57_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor
    _v8_multiplicities) _v57_index))))) (fun (_v58_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v58_rewriteNatural (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v59_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v59_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor
    _v8_multiplicities) _v59_index))))))) rfl (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (fun (_v60_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v60_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v60_index))))) (CropProductArithmetic.product_pointwise_equal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v61_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v61_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor
    _v8_multiplicities) _v61_index)))) (fun (_v62_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v62_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies _v5_steps _v7_position _v10_donor _v8_multiplicities)
    _v62_index)))) (fun (_v63_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor _v8_multiplicities) _v63_index) (fun
    (_v64_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v63_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor _v8_multiplicities) _v63_index))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v63_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v64_rewriteNatural)))) rfl ((moveRowCopies _v5_steps _v7_position _v10_donor _v8_multiplicities) _v63_index) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v8_multiplicities) _v63_index)
    ((CopyAllocationArithmetic.pointMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_donor
    (_v8_multiplicities _v7_position)) _v63_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v65_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v8_multiplicities) _v63_index)
    ((CopyAllocationArithmetic.pointMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_donor
    (_v8_multiplicities _v7_position)) _v63_index)) (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v63_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_donor) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v65_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v63_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_donor) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v66_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((CopyAllocationArithmetic.eraseMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position
    _v8_multiplicities) _v63_index) ((CopyAllocationArithmetic.pointMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_donor (_v8_multiplicities _v7_position)) _v63_index)) (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v63_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_donor) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v8_multiplicities) _v63_index)
    ((CopyAllocationArithmetic.pointMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_donor
    (_v8_multiplicities _v7_position)) _v63_index)) _v66_rewriteNatural))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (TriplingAllocationArithmetic.natSelector_constant
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v63_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_donor) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v8_multiplicities) _v63_index)
    ((CopyAllocationArithmetic.pointMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_donor
    (_v8_multiplicities _v7_position)) _v63_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v8_multiplicities) _v63_index)
    ((CopyAllocationArithmetic.pointMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_donor
    (_v8_multiplicities _v7_position)) _v63_index))))))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v67_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v67_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor _v8_multiplicities) _v67_index)))))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v68_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v68_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor
    _v8_multiplicities) _v68_index))))) (fun (_v69_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v69_rewriteNatural (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v70_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v70_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor
    _v8_multiplicities) _v70_index))))))) rfl (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (fun (_v71_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v71_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies
    _v5_steps _v7_position _v10_donor _v8_multiplicities) _v71_index))))) (CropProductArithmetic.product_pointwise_equal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v72_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v72_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((CropAllocation.moveRowCopies (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor
    _v8_multiplicities) _v72_index)))) (fun (_v73_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v73_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((moveRowCopies _v5_steps _v7_position _v10_donor _v8_multiplicities)
    _v73_index)))) (fun (_v74_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor _v8_multiplicities) _v74_index) (fun
    (_v75_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v74_index)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((CropAllocation.moveRowCopies
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v10_donor _v8_multiplicities) _v74_index))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v74_index))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v75_rewriteNatural)))) rfl ((moveRowCopies _v5_steps _v7_position _v10_donor _v8_multiplicities) _v74_index) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v8_multiplicities) _v74_index)
    ((CopyAllocationArithmetic.pointMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_donor
    (_v8_multiplicities _v7_position)) _v74_index)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v76_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v8_multiplicities) _v74_index)
    ((CopyAllocationArithmetic.pointMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_donor
    (_v8_multiplicities _v7_position)) _v74_index)) (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v74_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_donor) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v76_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v74_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_donor) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v77_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((CopyAllocationArithmetic.eraseMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position
    _v8_multiplicities) _v74_index) ((CopyAllocationArithmetic.pointMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_donor (_v8_multiplicities _v7_position)) _v74_index)) (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v74_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_donor) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v8_multiplicities) _v74_index)
    ((CopyAllocationArithmetic.pointMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_donor
    (_v8_multiplicities _v7_position)) _v74_index)) _v77_rewriteNatural))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (TriplingAllocationArithmetic.natSelector_constant
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v74_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) _v10_donor) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v8_multiplicities) _v74_index)
    ((CopyAllocationArithmetic.pointMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_donor
    (_v8_multiplicities _v7_position)) _v74_index)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((CopyAllocationArithmetic.eraseMass
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position _v8_multiplicities) _v74_index)
    ((CopyAllocationArithmetic.pointMass (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v10_donor
    (_v8_multiplicities _v7_position)) _v74_index)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v34_resultSideWithEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst _v34_resultSideWithEvidence)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v78_productPosition
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v79_weightPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v79_weightPosition))))) _v78_productPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v78_productPosition))))) (scheduleProduct (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps) (fun (_v80_productPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun
    (_v81_weightPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v81_weightPosition))))) _v80_productPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v8_multiplicities _v80_productPosition)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (PSigma.fst _v34_resultSideWithEvidence) (PSigma.fst
    _v34_resultSideWithEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (PSigma.fst _v34_resultSideWithEvidence))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.integerPowerExponentMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_block) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor))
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor)) (fun (_v82_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor) _v82_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v14_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v14_predecessor)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v15_successorPosition)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) (fun (_v83_productPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow ((fun (_v84_weightPosition :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) =>
    (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v84_weightPosition))))) _v83_productPosition)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v8_multiplicities _v83_productPosition))))))))))))) (PSigma.snd _v34_resultSideWithEvidence))) (PSigma.snd
    _v29_catalystSideWithEvidence))) (PSigma.snd _v23_diagonalSizeWithEvidence))) _v16_previousResult)

def swapMeasuredPrefix (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type) (_v3_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
    rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v5_steps :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_recipe :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.DoublingRecipeAtOrder _v4_order _v5_steps))
    (_v7_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_steps))) (_v8_multiplicities : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)))
    (_v9_allocation : (PrefixAllocation _v5_steps _v1_block (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position) _v8_multiplicities)) (_v12_earlier : (∀
    (_v10_earlierPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_earlierPosition) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)) → (∀ (_v11_multiplicities :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), ((PrefixAllocation _v5_steps _v1_block
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_earlierPosition) _v11_multiplicities) → (MeasuredPrefix _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v10_earlierPosition) _v6_recipe _v11_multiplicities)))))) (_v14_symmetry : (PSigma (fun (_v13_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v13_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) = (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v13_earlier)))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))) = (PSigma.fst ((PSigma.fst _v6_recipe)
    _v13_earlier))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v13_earlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd
    ((PSigma.fst _v6_recipe) _v13_earlier)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))))))))))) : (MeasuredPrefix _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v6_recipe _v8_multiplicities) :=
  ((fun (_v16_symmetryDonorWithEvidence : (PSigma (fun (_v15_symmetryDonor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v15_symmetryDonor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) = (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v15_symmetryDonor)))) (And ((PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position))) = (PSigma.fst ((PSigma.fst
    _v6_recipe) _v15_symmetryDonor))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v15_symmetryDonor)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v15_symmetryDonor)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))))))))))) => ((fun
    (_v19_predecessorWithEvidence : (PSigma (fun (_v17_predecessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v17_predecessor)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v17_predecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) ((∀ (_v18_laterPosition : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))), (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v17_predecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v18_laterPosition)) → (((moveRowCopies _v5_steps
    _v7_position (PSigma.fst _v16_symmetryDonorWithEvidence) _v8_multiplicities) _v18_laterPosition) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)))))) => (restrictMeasuredPrefix _v1_block _v2_K
    _v3_ring _v4_order _v5_steps _v6_recipe _v7_position _v8_multiplicities _v9_allocation (PSigma.fst
    _v16_symmetryDonorWithEvidence) (And.left (PSigma.snd _v16_symmetryDonorWithEvidence)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) (fun (_v20_substituted :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v2_K _v3_ring
    (packedBalancedRow _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((PSigma.fst _v6_recipe)
    _v7_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (packedBalancedRow _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst
    ((PSigma.fst _v6_recipe) (PSigma.fst _v16_symmetryDonorWithEvidence)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v20_substituted)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (PSigma.fst (PSigma.snd ((PSigma.fst
    _v6_recipe) _v7_position))) (fun (_v21_substituted : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v2_K _v3_ring
    (packedBalancedRow _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((PSigma.fst _v6_recipe)
    _v7_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position))))) (packedBalancedRow _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred _v21_substituted)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((PSigma.fst _v6_recipe) _v7_position))))))
    (packedBalancedRowSymmetry _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst ((PSigma.fst
    _v6_recipe) _v7_position))) (rdpc.MatrixMultiplicationExponent.FiniteData.pred (PSigma.fst (PSigma.snd ((PSigma.fst
    _v6_recipe) _v7_position))))) (PSigma.fst ((PSigma.fst _v6_recipe) (PSigma.fst _v16_symmetryDonorWithEvidence))) (And.left
    (And.right (And.right (PSigma.snd _v16_symmetryDonorWithEvidence))))) (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    (PSigma.fst _v16_symmetryDonorWithEvidence)))) (And.left (And.right (PSigma.snd _v16_symmetryDonorWithEvidence)))) (And.right
    (And.right (And.right (PSigma.snd _v16_symmetryDonorWithEvidence)))) (PSigma.fst _v19_predecessorWithEvidence) (And.left
    (PSigma.snd _v19_predecessorWithEvidence)) (_v12_earlier (PSigma.fst _v19_predecessorWithEvidence) (And.left (And.right
    (PSigma.snd _v19_predecessorWithEvidence))) (moveRowCopies _v5_steps _v7_position (PSigma.fst _v16_symmetryDonorWithEvidence)
    _v8_multiplicities) (And.intro (And.left (moveRowCopiesAllocation _v5_steps _v1_block _v7_position (PSigma.fst
    _v16_symmetryDonorWithEvidence) _v8_multiplicities _v9_allocation (And.left (PSigma.snd _v16_symmetryDonorWithEvidence))))
    (And.right (And.right (PSigma.snd _v19_predecessorWithEvidence))))))) (MidpointPredecessor.finitePredecessorSupportData
    _v5_steps _v7_position (moveRowCopies _v5_steps _v7_position (PSigma.fst _v16_symmetryDonorWithEvidence) _v8_multiplicities)
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v16_symmetryDonorWithEvidence))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v7_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v16_symmetryDonorWithEvidence)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    (PSigma.fst _v16_symmetryDonorWithEvidence)))) (And.left (PSigma.snd _v16_symmetryDonorWithEvidence))) (And.right
    (moveRowCopiesAllocation _v5_steps _v1_block _v7_position (PSigma.fst _v16_symmetryDonorWithEvidence) _v8_multiplicities
    _v9_allocation (And.left (PSigma.snd _v16_symmetryDonorWithEvidence))))))) _v14_symmetry)

def prependMeasuredTripling (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type) (_v3_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_recipeLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_previousPrefix : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_oldDiagonal :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_oldResult : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_selectedWords :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_carriedDiagonal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v12_movedInput : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) (_v13_newInput :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) (_v14_previousGeometry : (MeasuredGeometry _v1_block _v2_K
    _v3_ring _v4_precision _v5_recipeLength _v6_previousPrefix _v7_oldDiagonal _v8_catalystSide _v9_oldResult _v12_movedInput))
    (_v15_firstStageInput : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) (_v16_firstStageOutput :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) (_v17_secondStageOutput :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) (_v18_prepareNewInput :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousPrefix)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring _v13_newInput
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_oldDiagonal _v11_carriedDiagonal))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v8_catalystSide)))) _v15_firstStageInput)) (_v19_firstStage : (BoundedPolynomialStage _v2_K _v3_ring _v15_firstStageInput
    _v16_firstStageOutput (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v1_block)))) (_v20_secondStage : (BoundedPolynomialStage _v2_K
    _v3_ring _v16_firstStageOutput _v17_secondStageOutput (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v1_block)))) (_v21_passToPredecessor :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v2_K _v3_ring
    _v17_secondStageOutput (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_previousPrefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring _v12_movedInput (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring _v7_oldDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v8_catalystSide))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords))))))
    (_v22_nonemptySelectedWords : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v10_selectedWords)) (_v23_extraBudget : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v11_carriedDiagonal
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))))))))))
    _v1_block)))) (_v24_positiveDiagonal : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v11_carriedDiagonal)) : (MeasuredGeometry _v1_block _v2_K _v3_ring _v4_precision _v5_recipeLength
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v6_previousPrefix) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v7_oldDiagonal _v11_carriedDiagonal) _v8_catalystSide (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_oldResult
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)) _v13_newInput) :=
  (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v14_previousGeometry))) (PSigma.mk (fun (_v25_stageNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))))) => (xmlSumElim% ((fun
    (_v26_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) = _v25_stageNode)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))) (fun (_v27_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) _v15_firstStageInput
    _v25_stageNode _v26_firstIndex))) ((fun (_v29_laterIndex : (PSigma (fun (_v28_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry))))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry))) _v28_tailOrdinal) =
    _v25_stageNode)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry))) (PSigma.fst _v29_laterIndex)) (fun
    (_v30_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) ((fun (_v31_stageNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry))))) => (xmlSumElim% ((fun
    (_v32_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry))) = _v31_stageNode)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry))) (fun (_v33_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) _v16_firstStageOutput
    _v31_stageNode _v32_firstIndex))) ((fun (_v35_laterIndex : (PSigma (fun (_v34_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)) _v34_tailOrdinal) =
    _v31_stageNode)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)) (PSigma.fst _v35_laterIndex)) (fun
    (_v36_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) ((fun (_v37_stageNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => (xmlSumElim% ((fun (_v38_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v14_previousGeometry)) = _v37_stageNode)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v14_previousGeometry)) (fun (_v39_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) _v17_secondStageOutput
    _v37_stageNode _v38_firstIndex))) ((fun (_v41_laterIndex : (PSigma (fun (_v40_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v14_previousGeometry))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (PSigma.fst _v14_previousGeometry) _v40_tailOrdinal) =
    _v37_stageNode)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (PSigma.fst _v14_previousGeometry) (PSigma.fst _v41_laterIndex)) (fun
    (_v42_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) ((fun (_v43_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v14_previousGeometry))) => ((fun (_v44_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring ((PSigma.fst (PSigma.snd _v14_previousGeometry)) _v44_node)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (PSigma.fst _v14_previousGeometry) _v43_tailIndex))) (PSigma.fst
    _v41_laterIndex)) _v37_stageNode (PSigma.snd _v41_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (PSigma.fst _v14_previousGeometry) _v37_stageNode))))
    (PSigma.fst _v35_laterIndex)) _v31_stageNode (PSigma.snd _v35_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v14_previousGeometry)) _v31_stageNode)))) (PSigma.fst _v29_laterIndex)) _v25_stageNode (PSigma.snd
    _v29_laterIndex)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry))) _v25_stageNode)))) (PSigma.mk _v18_prepareNewInput (PSigma.mk
    (theTriplingExitComposesCorrectlyEvenForAnEmptyPredecessorStageList _v2_K _v3_ring (PSigma.fst _v14_previousGeometry) (fun
    (_v45_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v14_previousGeometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring ((PSigma.fst
    (PSigma.snd _v14_previousGeometry)) _v45_node)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords))))) _v17_secondStageOutput
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_oldResult (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_selectedWords _v10_selectedWords)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_oldDiagonal _v11_carriedDiagonal))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v8_catalystSide)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
    _v3_ring _v17_secondStageOutput
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_previousPrefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring _v12_movedInput (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring _v7_oldDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v8_catalystSide))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)))) ((fun (_v46_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring ((PSigma.fst (PSigma.snd _v14_previousGeometry)) _v46_node)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v14_previousGeometry))) _v21_passToPredecessor
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_previousPrefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring _v12_movedInput (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring _v7_oldDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v8_catalystSide)))) ((PSigma.fst (PSigma.snd _v14_previousGeometry))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v14_previousGeometry)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords))) (PSigma.fst (PSigma.snd
    (PSigma.snd _v14_previousGeometry)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
    _v3_ring ((fun (_v47_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring ((PSigma.fst
    (PSigma.snd _v14_previousGeometry)) _v47_node)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v14_previousGeometry))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring _v9_oldResult)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_oldDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_oldResult (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v10_selectedWords _v10_selectedWords)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_oldDiagonal _v11_carriedDiagonal))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v8_catalystSide)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring ((PSigma.fst (PSigma.snd _v14_previousGeometry))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v14_previousGeometry))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v9_oldResult) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_oldDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords))) (PSigma.fst (PSigma.snd
    (PSigma.snd (PSigma.snd _v14_previousGeometry))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords))))) (regroupTriplingOutput
    _v2_K _v3_ring _v9_oldResult _v7_oldDiagonal _v8_catalystSide _v10_selectedWords _v11_carriedDiagonal))) (PSigma.mk
    (prependBoundedStage _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry))
    (fun (_v48_stageNode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry))))) => (xmlSumElim% ((fun (_v49_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry))) = _v48_stageNode)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry))) (fun (_v50_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) _v16_firstStageOutput
    _v48_stageNode _v49_firstIndex))) ((fun (_v52_laterIndex : (PSigma (fun (_v51_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)) _v51_tailOrdinal) =
    _v48_stageNode)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)) (PSigma.fst _v52_laterIndex)) (fun
    (_v53_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry))))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) ((fun (_v54_stageNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => (xmlSumElim% ((fun (_v55_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v14_previousGeometry)) = _v54_stageNode)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v14_previousGeometry)) (fun (_v56_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) _v17_secondStageOutput
    _v54_stageNode _v55_firstIndex))) ((fun (_v58_laterIndex : (PSigma (fun (_v57_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v14_previousGeometry))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (PSigma.fst _v14_previousGeometry) _v57_tailOrdinal) =
    _v54_stageNode)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (PSigma.fst _v14_previousGeometry) (PSigma.fst _v58_laterIndex)) (fun
    (_v59_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) ((fun (_v60_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v14_previousGeometry))) => ((fun (_v61_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring ((PSigma.fst (PSigma.snd _v14_previousGeometry)) _v61_node)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (PSigma.fst _v14_previousGeometry) _v60_tailIndex))) (PSigma.fst
    _v58_laterIndex)) _v54_stageNode (PSigma.snd _v58_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (PSigma.fst _v14_previousGeometry) _v54_stageNode))))
    (PSigma.fst _v52_laterIndex)) _v48_stageNode (PSigma.snd _v52_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (PSigma.fst _v14_previousGeometry)) _v48_stageNode)))) _v15_firstStageInput (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))
    _v1_block)) (prependBoundedStage _v2_K _v3_ring (PSigma.fst _v14_previousGeometry) (fun (_v62_stageNode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => (xmlSumElim% ((fun (_v63_firstIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (PSigma.fst _v14_previousGeometry)) = _v62_stageNode)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v14_previousGeometry)) (fun (_v64_replaceCoordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) _v17_secondStageOutput
    _v62_stageNode _v63_firstIndex))) ((fun (_v66_laterIndex : (PSigma (fun (_v65_tailOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v14_previousGeometry))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (PSigma.fst _v14_previousGeometry) _v65_tailOrdinal) =
    _v62_stageNode)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (PSigma.fst _v14_previousGeometry) (PSigma.fst _v66_laterIndex)) (fun
    (_v67_replaceCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))) =>
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) ((fun (_v68_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v14_previousGeometry))) => ((fun (_v69_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring ((PSigma.fst (PSigma.snd _v14_previousGeometry)) _v69_node)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (PSigma.fst _v14_previousGeometry) _v68_tailIndex))) (PSigma.fst
    _v66_laterIndex)) _v62_stageNode (PSigma.snd _v66_laterIndex))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (PSigma.fst _v14_previousGeometry) _v62_stageNode))))
    _v16_firstStageOutput (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v1_block)) (replaceMeasuredEntry _v2_K _v3_ring (PSigma.fst
    _v14_previousGeometry) (fun (_v70_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v14_previousGeometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring ((PSigma.fst
    (PSigma.snd _v14_previousGeometry)) _v70_node)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords))))) _v17_secondStageOutput
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v1_block))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
    _v3_ring _v17_secondStageOutput
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_previousPrefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring _v12_movedInput (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring _v7_oldDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v8_catalystSide))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)))) ((fun (_v71_node :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst
    _v14_previousGeometry)))) => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring ((PSigma.fst (PSigma.snd _v14_previousGeometry)) _v71_node)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v14_previousGeometry))) _v21_passToPredecessor
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_previousPrefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring _v12_movedInput (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring _v7_oldDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v8_catalystSide)))) ((PSigma.fst (PSigma.snd _v14_previousGeometry))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v14_previousGeometry)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords))) (PSigma.fst (PSigma.snd
    (PSigma.snd _v14_previousGeometry)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords)))))) (fun (_v72_stage :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst _v14_previousGeometry))) => (PSigma.mk (PSigma.fst ((PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v14_previousGeometry))))) _v72_stage)) (PSigma.mk (fun (_v73_unused : Unit)
    => (thePredecessorPolynomialStagesCarryTheReturnedTriplingFactors _v2_K _v3_ring ((PSigma.fst (PSigma.snd
    _v14_previousGeometry)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition
    (PSigma.fst _v14_previousGeometry) _v72_stage)) ((PSigma.fst (PSigma.snd _v14_previousGeometry))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (PSigma.fst _v14_previousGeometry) _v72_stage))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v11_carriedDiagonal) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords))) (PSigma.fst ((PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v14_previousGeometry))))) _v72_stage)) ((PSigma.fst (PSigma.snd ((PSigma.fst
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v14_previousGeometry))))) _v72_stage))) Unit.unit))) (PSigma.snd (PSigma.snd
    ((PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v14_previousGeometry))))) _v72_stage))))))) _v20_secondStage)
    _v19_firstStage) (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v7_oldDiagonal
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v11_carriedDiagonal (And.left (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v14_previousGeometry))))))
    _v24_positiveDiagonal) (And.intro (And.left (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v14_previousGeometry))))))) (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_oldResult
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v10_selectedWords _v10_selectedWords) (And.left (And.right (And.right
    (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v14_previousGeometry))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v10_selectedWords
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v10_selectedWords _v22_nonemptySelectedWords _v22_nonemptySelectedWords)) (And.intro
    (theActualTriplingConstructionUsesOnlyTwoMoreStages (PSigma.fst _v14_previousGeometry) _v6_previousPrefix (And.left (And.right
    (And.right (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v14_previousGeometry))))))))))
    (extendDiagonalBudget _v7_oldDiagonal _v8_catalystSide _v11_carriedDiagonal _v6_previousPrefix _v1_block (And.right (And.right
    (And.right (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v14_previousGeometry)))))))))
    _v23_extraBudget))))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
