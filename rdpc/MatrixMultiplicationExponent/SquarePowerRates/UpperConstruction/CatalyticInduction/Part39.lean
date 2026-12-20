import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part38

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingWordCounts

theorem actualTernaryCountEqualsTheBucketSize (_v1_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_selectedWord : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) : ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (selectedTernaryMultiplicities _v1_wordLength _v2_selectedWord)) = (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength) (fun (_v3_testedWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (xmlSumElim% ((fun (_v5_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) ((fun (_v4_wordToClassify :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (ternaryWordBucket _v1_wordLength _v4_wordToClassify)) _v3_testedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) (ternaryWordBucket _v1_wordLength _v2_selectedWord)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v7_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) ((fun (_v6_wordToClassify :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (ternaryWordBucket _v1_wordLength _v6_wordToClassify)) _v3_testedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) (ternaryWordBucket _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) ((fun (_v8_wordToClassify : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength))) => (ternaryWordBucket _v1_wordLength
    _v8_wordToClassify)) _v3_testedWord)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (ternaryWordBucket _v1_wordLength
    _v2_selectedWord)))))))) :=
  (pointwiseCongruenceOfNaturalSums (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength) (fun (_v9_wordTestedByMultiplicity : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v10_symbolToCheck : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (xmlSumElim% ((fun (_v11_equalityReceipt :
    ((countAnActualTernarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v9_wordTestedByMultiplicity) _v10_symbolToCheck) = ((selectedTernaryMultiplicities _v1_wordLength _v2_selectedWord)
    _v10_symbolToCheck))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v12_inequalityReceipt : ((((countAnActualTernarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v9_wordTestedByMultiplicity) _v10_symbolToCheck) = ((selectedTernaryMultiplicities _v1_wordLength _v2_selectedWord)
    _v10_symbolToCheck)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countAnActualTernarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v9_wordTestedByMultiplicity) _v10_symbolToCheck)
    ((selectedTernaryMultiplicities _v1_wordLength _v2_selectedWord) _v10_symbolToCheck))))))) (fun (_v13_wordTestedByBucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (xmlSumElim% ((fun (_v14_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (ternaryWordBucket _v1_wordLength
    _v13_wordTestedByBucket)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (ternaryWordBucket _v1_wordLength _v2_selectedWord))))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v15_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (ternaryWordBucket _v1_wordLength
    _v13_wordTestedByBucket)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (ternaryWordBucket _v1_wordLength _v2_selectedWord)))
    → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (ternaryWordBucket _v1_wordLength
    _v13_wordTestedByBucket)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (ternaryWordBucket _v1_wordLength
    _v2_selectedWord)))))) (fun (_v16_sameMembership : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength))) => (threeCountTestMatchesTheTwoCountBucket
    _v1_wordLength _v2_selectedWord _v16_sameMembership)))

def ternaryWordCountWitnessData (_v1_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_selectedWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) (_v9_bucketBound : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength) (fun (_v3_testedWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (xmlSumElim% ((fun (_v5_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) ((fun (_v4_wordToClassify :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (ternaryWordBucket _v1_wordLength _v4_wordToClassify)) _v3_testedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) (ternaryWordBucket _v1_wordLength _v2_selectedWord)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v7_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) ((fun (_v6_wordToClassify :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (ternaryWordBucket _v1_wordLength _v6_wordToClassify)) _v3_testedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) (ternaryWordBucket _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) ((fun (_v8_wordToClassify : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength))) => (ternaryWordBucket _v1_wordLength
    _v8_wordToClassify)) _v3_testedWord)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (ternaryWordBucket _v1_wordLength
    _v2_selectedWord)))))))))) : (PSigma (fun (_v10_firstCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma
    (fun (_v11_secondCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v12_thirdCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v13_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v10_firstCopies _v11_secondCopies) _v12_thirdCopies) = _v1_wordLength) (And
    (_v13_wordCount = (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (fun (_v14_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (xmlSumElim% ((fun (_v15_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v14_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v10_firstCopies)) ((fun (_v16_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v14_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v17_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v14_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v11_secondCopies)) ((fun (_v18_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v14_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => _v12_thirdCopies)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v14_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v14_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v13_wordCount)))))))))))) :=
  (PSigma.mk (countAnActualTernarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (countAnActualTernarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk (countAnActualTernarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (selectedTernaryMultiplicities _v1_wordLength _v2_selectedWord)) (And.intro (theThreeSymbolCountsExhaustTheWord _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength _v2_selectedWord)) (And.intro rfl (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) (fun (_v19_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v19_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (selectedTernaryMultiplicities _v1_wordLength _v2_selectedWord))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength) (fun (_v20_testedWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (xmlSumElim% ((fun (_v22_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) ((fun (_v21_wordToClassify :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (ternaryWordBucket _v1_wordLength _v21_wordToClassify)) _v20_testedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) (ternaryWordBucket _v1_wordLength _v2_selectedWord)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v24_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) ((fun (_v23_wordToClassify :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (ternaryWordBucket _v1_wordLength _v23_wordToClassify)) _v20_testedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) (ternaryWordBucket _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) ((fun (_v25_wordToClassify : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength))) => (ternaryWordBucket _v1_wordLength
    _v25_wordToClassify)) _v20_testedWord)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (ternaryWordBucket _v1_wordLength
    _v2_selectedWord))))))) (fun (_v26_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) _v26_rewriteNatural))) _v9_bucketBound
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (selectedTernaryMultiplicities _v1_wordLength _v2_selectedWord)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (selectedTernaryMultiplicities _v1_wordLength _v2_selectedWord)) (fun (_v27_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v27_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (selectedTernaryMultiplicities _v1_wordLength _v2_selectedWord)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength) (fun (_v28_testedWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (xmlSumElim% ((fun (_v30_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) ((fun (_v29_wordToClassify :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (ternaryWordBucket _v1_wordLength _v29_wordToClassify)) _v28_testedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) (ternaryWordBucket _v1_wordLength _v2_selectedWord)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v32_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) ((fun (_v31_wordToClassify :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v1_wordLength))) => (ternaryWordBucket _v1_wordLength _v31_wordToClassify)) _v28_testedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) (ternaryWordBucket _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) ((fun (_v33_wordToClassify : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength))) => (ternaryWordBucket _v1_wordLength
    _v33_wordToClassify)) _v28_testedWord)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (ternaryWordBucket _v1_wordLength
    _v2_selectedWord))))))) (actualTernaryCountEqualsTheBucketSize _v1_wordLength _v2_selectedWord)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v34_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v34_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (fun (_v35_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v35_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v36_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v36_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (fun (_v37_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v37_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) (fun (_v38_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v38_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (fun (_v39_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v39_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.pow_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)))))))))))))

def wordInLargestBucketData (_v1_numberOfBins : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_numberOfWords :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_binsOfActualWords : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins) _v2_numberOfWords)) (_v4_firstBin :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) (_v5_hasAWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_numberOfWords)) : (PSigma (fun (_v6_selectedWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    _v2_numberOfWords (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numberOfBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords (fun (_v7_testedWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v8_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v7_testedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v6_selectedWord)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v9_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v7_testedWord)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v6_selectedWord))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords _v7_testedWord)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords _v6_selectedWord))))))))))) :=
  ((fun (_v22_winningBinWithEvidence : (PSigma (fun (_v10_winningBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_numberOfBins)) => ((∀ (_v11_comparisonBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE ((fun (_v12_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_numberOfBins)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v13_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v14_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v15_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v14_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v13_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v16_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v14_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v13_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v14_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v13_bucket)))))) _v12_row))) _v11_comparisonBin)
    ((fun (_v17_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v18_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v19_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v20_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v19_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v18_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v21_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v19_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v18_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v19_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v18_bucket)))))) _v17_row))) _v10_winningBin))) :
    Prop)))) => (xmlSumElim% ((fun (_v28_zeroBin : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE ((fun (_v23_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v2_numberOfWords ((fun (_v24_bucket : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v25_word
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v26_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v25_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v24_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v27_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v25_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v24_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v25_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v24_bucket)))))) _v23_row))) (PSigma.fst
    _v22_winningBinWithEvidence)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim (PSigma (fun
    (_v29_selectedWord : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_numberOfWords (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numberOfBins (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords (fun (_v30_testedWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v31_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v30_testedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v29_selectedWord)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v32_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v30_testedWord)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v29_selectedWord))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords _v30_testedWord)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords _v29_selectedWord)))))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numberOfBins ((fun (_v33_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v2_numberOfWords ((fun (_v34_bucket : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v35_word
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v36_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v35_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v34_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v37_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v35_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v34_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v35_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v34_bucket)))))) _v33_row))) (PSigma.fst
    _v22_winningBinWithEvidence))) (fun (_v38_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v38_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v2_numberOfWords (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numberOfBins ((fun (_v39_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v40_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v41_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v42_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v41_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v40_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v43_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v41_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v40_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v41_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v40_bucket)))))) _v39_row))) (PSigma.fst
    _v22_winningBinWithEvidence))) _v5_hasAWord (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun (_v44_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v2_numberOfWords ((fun (_v45_bucket : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v46_word
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v47_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v46_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v45_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v48_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v46_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v45_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v46_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v45_bucket)))))) _v44_row)))) (fun
    (_v49_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v49_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numberOfBins ((fun (_v50_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v51_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v52_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v53_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v52_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v51_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v54_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v52_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v51_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v52_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v51_bucket)))))) _v50_row))) (PSigma.fst
    _v22_winningBinWithEvidence))))) (naturalSumBoundedByNumberOfEntries _v1_numberOfBins (fun (_v55_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v2_numberOfWords ((fun (_v56_bucket : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v57_word
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v58_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v57_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v56_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v59_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v57_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v56_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v57_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v56_bucket)))))) _v55_row))) ((fun (_v60_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v2_numberOfWords ((fun (_v61_bucket : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v62_word
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v63_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v62_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v61_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v64_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v62_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v61_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v62_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v61_bucket)))))) _v60_row))) (PSigma.fst
    _v22_winningBinWithEvidence)) (PSigma.snd _v22_winningBinWithEvidence)) _v2_numberOfWords (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_numberOfWords
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v65_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun
    (_v66_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v67_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v68_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v69_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v68_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v67_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v70_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v68_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v67_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v68_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v67_bucket)))))) _v66_row)))) _v65_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v2_numberOfWords (fun (_v71_everyWordHasABucket : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v72_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun
    (_v73_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v74_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v75_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v76_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v75_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v74_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v77_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v75_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v74_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v75_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v74_bucket)))))) _v73_row)))) _v72_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v2_numberOfWords (fun (_v78_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun (_v79_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => ((fun (_v80_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v81_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v82_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v81_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v80_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v83_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v81_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v80_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v81_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v80_bucket)))))) _v79_rowInColumn _v78_column)))))
    (fun (_v84_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun
    (_v85_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v86_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v87_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v88_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v87_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v86_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v89_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v87_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v86_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v87_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v86_bucket)))))) _v85_row)))) _v84_rewriteNatural))
    (interchangeTwoNaturalSums _v1_numberOfBins _v2_numberOfWords (fun (_v90_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v91_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v92_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v91_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v90_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v93_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v91_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v90_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v91_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v90_bucket)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords (fun (_v94_everyWordHasABucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (pointwiseCongruenceOfNaturalSums _v2_numberOfWords (fun (_v95_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_numberOfWords)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun (_v96_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => ((fun (_v97_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v98_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v99_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v98_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v97_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v100_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v98_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v97_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v98_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v97_bucket)))))) _v96_rowInColumn _v95_column))))
    (fun (_v101_everyWordHasABucket : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v102_wordWithUniqueBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v103_candidateIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (xmlSumElim% ((fun (_v104_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v103_candidateIndex))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v105_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v102_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v103_candidateIndex)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins _v103_candidateIndex))))) (_v3_binsOfActualWords _v102_wordWithUniqueBin)) (fun (_v106_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun (_v107_candidateIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (xmlSumElim% ((fun (_v108_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v107_candidateIndex))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v109_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v102_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v107_candidateIndex)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins _v107_candidateIndex)))))) _v106_rewriteNatural)) (oneTermOfNaturalSum _v1_numberOfBins
    (_v3_binsOfActualWords _v102_wordWithUniqueBin) (fun (_v110_candidateIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_numberOfBins)) => (xmlSumElim% ((fun (_v111_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins _v110_candidateIndex))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v112_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v110_candidateIndex)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v110_candidateIndex))))) (fun (_v113_offDiagonal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v114_differentIndex : (((_v113_offDiagonal =
    (_v3_binsOfActualWords _v102_wordWithUniqueBin)) → False) : Prop)) => (xmlSumRec% ((fun (_v119_equalityOutcome :
    (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v102_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v113_offDiagonal)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v113_offDiagonal)) → False) : Prop)))) =>
    ((xmlSumElim% ((fun (_v120_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (_v3_binsOfActualWords _v102_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    _v113_offDiagonal))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v121_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v113_offDiagonal)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v119_equalityOutcome)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v113_offDiagonal))) ((fun (_v115_equalNaturals :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v113_offDiagonal))) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) ((fun (_v116_valueEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v113_offDiagonal))) => (_v114_differentIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v1_numberOfBins _v113_offDiagonal (_v3_binsOfActualWords
    _v102_wordWithUniqueBin) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) (fun
    (_v117_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v117_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins _v113_offDiagonal) _v116_valueEquality)))) _v115_equalNaturals)))) ((fun (_v118_differentNaturals :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v113_offDiagonal)) → False) : Prop)) => rfl))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumRec%
    ((fun (_v124_equalityOutcome : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (_v3_binsOfActualWords _v102_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (_v3_binsOfActualWords _v102_wordWithUniqueBin)))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (_v3_binsOfActualWords _v102_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (_v3_binsOfActualWords _v102_wordWithUniqueBin))) → False) : Prop)))) => ((xmlSumElim% ((fun (_v125_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v126_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v102_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v102_wordWithUniqueBin))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v124_equalityOutcome)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin))))
    ((fun (_v122_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v102_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v102_wordWithUniqueBin)))) => rfl)) ((fun (_v123_differentNaturals :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v102_wordWithUniqueBin))) →
    False) : Prop)) => (@False.elim (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v123_differentNaturals rfl))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_numberOfWords
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (sumOfARepeatedNatural _v2_numberOfWords (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_numberOfWords (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v2_numberOfWords) (fun (_v127_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_numberOfWords
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v127_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_numberOfWords
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_numberOfWords (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v2_numberOfWords)))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numberOfBins rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v128_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numberOfBins ((fun
    (_v129_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v130_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v131_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v132_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v131_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v130_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v133_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v131_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v130_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v131_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v130_bucket)))))) _v129_row))) (PSigma.fst
    _v22_winningBinWithEvidence))) _v128_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun
    (_v134_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v135_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v136_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v137_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v136_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v135_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v138_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v136_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v135_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v136_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v135_bucket)))))) _v134_row))) (PSigma.fst
    _v22_winningBinWithEvidence)) (fun (_v139_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numberOfBins ((fun
    (_v140_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v141_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v142_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v143_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v142_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v141_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v144_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v142_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v141_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v142_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v141_bucket)))))) _v140_row))) (PSigma.fst
    _v22_winningBinWithEvidence))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numberOfBins _v139_rewriteNatural))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq ((fun
    (_v145_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v146_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v147_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v148_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v147_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v146_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v149_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v147_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v146_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v147_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v146_bucket)))))) _v145_row))) (PSigma.fst
    _v22_winningBinWithEvidence)) _v28_zeroBin)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_zero _v1_numberOfBins))))))) ((fun (_v155_positiveBin :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) ((fun (_v150_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_numberOfBins)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v151_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v152_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v153_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v152_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v151_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v154_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v152_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v151_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v152_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v151_bucket)))))) _v150_row))) (PSigma.fst
    _v22_winningBinWithEvidence)))) => ((fun (_v161_actualWordInChosenBucketWithEvidence : (PSigma (fun
    (_v156_actualWordInChosenBucket : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (((fun (_v157_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v158_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v159_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v158_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v157_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v160_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v158_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v157_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v158_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v157_bucket)))))) (PSigma.fst
    _v22_winningBinWithEvidence)) _v156_actualWordInChosenBucket))))) => (PSigma.mk (PSigma.fst
    _v161_actualWordInChosenBucketWithEvidence) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)
    (PSigma.fst _v22_winningBinWithEvidence) (fun (_v162_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_numberOfBins)) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v2_numberOfWords
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_numberOfBins (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v2_numberOfWords (fun (_v163_testedWord : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) =>
    (xmlSumElim% ((fun (_v164_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (_v3_binsOfActualWords _v163_testedWord)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    _v162_rewriteIndex))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v165_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v163_testedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v162_rewriteIndex)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v163_testedWord))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v162_rewriteIndex))))))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun
    (_v166_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v167_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v168_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v169_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v168_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v167_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v170_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v168_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v167_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v168_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v167_bucket)))))) _v166_row)))) (fun
    (_v171_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v171_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v1_numberOfBins ((fun (_v172_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v173_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v174_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v175_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v174_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v173_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v176_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v174_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v173_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v174_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v173_bucket)))))) _v172_row))) (PSigma.fst
    _v22_winningBinWithEvidence))))) (naturalSumBoundedByNumberOfEntries _v1_numberOfBins (fun (_v177_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v2_numberOfWords ((fun (_v178_bucket : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun
    (_v179_word : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun
    (_v180_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v179_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v178_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v181_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v179_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v178_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v179_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v178_bucket)))))) _v177_row))) ((fun (_v182_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v2_numberOfWords ((fun (_v183_bucket : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun
    (_v184_word : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun
    (_v185_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v184_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v183_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v186_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v184_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v183_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v184_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v183_bucket)))))) _v182_row))) (PSigma.fst
    _v22_winningBinWithEvidence)) (PSigma.snd _v22_winningBinWithEvidence)) _v2_numberOfWords (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_numberOfWords
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v187_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun
    (_v188_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v189_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v190_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v191_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v190_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v189_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v192_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v190_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v189_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v190_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v189_bucket)))))) _v188_row))))
    _v187_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords (fun (_v193_everyWordHasABucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v194_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun
    (_v195_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v196_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v197_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v198_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v197_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v196_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v199_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v197_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v196_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v197_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v196_bucket)))))) _v195_row))))
    _v194_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords (fun (_v200_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_numberOfBins (fun (_v201_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => ((fun
    (_v202_bucket : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v203_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v204_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v203_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v202_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v205_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v203_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v202_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v203_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v202_bucket)))))) _v201_rowInColumn _v200_column)))))
    (fun (_v206_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun
    (_v207_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v208_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v209_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v210_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v209_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v208_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v211_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v209_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v208_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v209_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v208_bucket)))))) _v207_row))))
    _v206_rewriteNatural)) (interchangeTwoNaturalSums _v1_numberOfBins _v2_numberOfWords (fun (_v212_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v213_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v214_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v213_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v212_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v215_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v213_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v212_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v213_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v212_bucket)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords (fun (_v216_everyWordHasABucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (pointwiseCongruenceOfNaturalSums _v2_numberOfWords (fun (_v217_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v2_numberOfWords)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun (_v218_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => ((fun (_v219_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v220_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v221_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v220_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v219_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v222_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v220_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v219_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v220_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v219_bucket)))))) _v218_rowInColumn _v217_column))))
    (fun (_v223_everyWordHasABucket : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v224_wordWithUniqueBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v225_candidateIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (xmlSumElim% ((fun (_v226_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v225_candidateIndex))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v227_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v224_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v225_candidateIndex)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins _v225_candidateIndex))))) (_v3_binsOfActualWords _v224_wordWithUniqueBin)) (fun (_v228_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfBins (fun (_v229_candidateIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (xmlSumElim% ((fun (_v230_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v229_candidateIndex))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v231_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v224_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v229_candidateIndex)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins _v229_candidateIndex)))))) _v228_rewriteNatural)) (oneTermOfNaturalSum _v1_numberOfBins
    (_v3_binsOfActualWords _v224_wordWithUniqueBin) (fun (_v232_candidateIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_numberOfBins)) => (xmlSumElim% ((fun (_v233_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins _v232_candidateIndex))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v234_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v232_candidateIndex)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v232_candidateIndex))))) (fun (_v235_offDiagonal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v236_differentIndex : (((_v235_offDiagonal =
    (_v3_binsOfActualWords _v224_wordWithUniqueBin)) → False) : Prop)) => (xmlSumRec% ((fun (_v241_equalityOutcome :
    (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v224_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v235_offDiagonal)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v235_offDiagonal)) → False) : Prop)))) =>
    ((xmlSumElim% ((fun (_v242_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (_v3_binsOfActualWords _v224_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    _v235_offDiagonal))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v243_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v235_offDiagonal)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v241_equalityOutcome)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v235_offDiagonal))) ((fun (_v237_equalNaturals :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v235_offDiagonal))) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) ((fun (_v238_valueEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v235_offDiagonal))) => (_v236_differentIndex
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v1_numberOfBins _v235_offDiagonal (_v3_binsOfActualWords
    _v224_wordWithUniqueBin) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) (fun
    (_v239_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v239_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins _v235_offDiagonal) _v238_valueEquality)))) _v237_equalNaturals)))) ((fun (_v240_differentNaturals :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v235_offDiagonal)) → False) : Prop)) => rfl))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumRec%
    ((fun (_v246_equalityOutcome : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (_v3_binsOfActualWords _v224_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (_v3_binsOfActualWords _v224_wordWithUniqueBin)))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (_v3_binsOfActualWords _v224_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (_v3_binsOfActualWords _v224_wordWithUniqueBin))) → False) : Prop)))) => ((xmlSumElim% ((fun (_v247_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v248_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v224_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v224_wordWithUniqueBin))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v246_equalityOutcome)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin))))
    ((fun (_v244_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v224_wordWithUniqueBin)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v224_wordWithUniqueBin)))) => rfl)) ((fun (_v245_differentNaturals :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v224_wordWithUniqueBin))) →
    False) : Prop)) => (@False.elim (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v245_differentNaturals rfl))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_numberOfWords
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (sumOfARepeatedNatural _v2_numberOfWords (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v2_numberOfWords (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v2_numberOfWords) (fun (_v249_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v2_numberOfWords
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v249_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v2_numberOfWords
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v2_numberOfWords (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul _v2_numberOfWords)))) (_v3_binsOfActualWords
    (PSigma.fst _v161_actualWordInChosenBucketWithEvidence)) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_numberOfBins) (_v3_binsOfActualWords (PSigma.fst _v161_actualWordInChosenBucketWithEvidence)) (fun (_v250_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_numberOfBins) _v250_rewriteIndex (_v3_binsOfActualWords (PSigma.fst _v161_actualWordInChosenBucketWithEvidence)))) rfl
    (PSigma.fst _v22_winningBinWithEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v1_numberOfBins
    (_v3_binsOfActualWords (PSigma.fst _v161_actualWordInChosenBucketWithEvidence)) (PSigma.fst _v22_winningBinWithEvidence)
    ((xmlSumRec% ((fun (_v255_equalityOutcome : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords (PSigma.fst _v161_actualWordInChosenBucketWithEvidence))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (PSigma.fst _v22_winningBinWithEvidence))))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords (PSigma.fst
    _v161_actualWordInChosenBucketWithEvidence))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (PSigma.fst _v22_winningBinWithEvidence))) → False) : Prop)))) => (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumElim%
    ((fun (_v256_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    (PSigma.fst _v161_actualWordInChosenBucketWithEvidence))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (PSigma.fst _v22_winningBinWithEvidence)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v257_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords (PSigma.fst
    _v161_actualWordInChosenBucketWithEvidence))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (PSigma.fst _v22_winningBinWithEvidence))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v255_equalityOutcome))) → ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    (PSigma.fst _v161_actualWordInChosenBucketWithEvidence))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (PSigma.fst _v22_winningBinWithEvidence)))) : Prop)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (_v3_binsOfActualWords (PSigma.fst _v161_actualWordInChosenBucketWithEvidence)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (PSigma.fst _v22_winningBinWithEvidence)))) ((fun
    (_v251_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    (PSigma.fst _v161_actualWordInChosenBucketWithEvidence))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    _v1_numberOfBins (PSigma.fst _v22_winningBinWithEvidence)))) => (fun (_v252_positiveIndicator :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v251_equalNaturals))) ((fun (_v253_differentNaturals :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords (PSigma.fst
    _v161_actualWordInChosenBucketWithEvidence))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (PSigma.fst _v22_winningBinWithEvidence))) → False) : Prop)) => (fun (_v254_impossiblePositiveZero :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords (PSigma.fst
    _v161_actualWordInChosenBucketWithEvidence))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins
    (PSigma.fst _v22_winningBinWithEvidence))) (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v254_impossiblePositiveZero)))))) (PSigma.snd
    _v161_actualWordInChosenBucketWithEvidence))))))) (firstPositiveWordEntryData _v2_numberOfWords ((fun (_v258_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v259_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v260_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v259_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v258_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v261_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v259_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v258_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v259_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v258_bucket)))))) (PSigma.fst
    _v22_winningBinWithEvidence)) _v155_positiveBin)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare ((fun
    (_v262_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v263_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v264_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v265_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v264_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v263_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v266_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v264_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v263_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v264_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v263_bucket)))))) _v262_row))) (PSigma.fst
    _v22_winningBinWithEvidence)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v267_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v268_witnessIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v267_trialBound)), (∀ (_v269_table :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v267_trialBound)),
    (PSigma (fun (_v270_maximizingIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v267_trialBound)) => ((∀
    (_v271_comparisonIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v267_trialBound)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v269_table _v271_comparisonIndex) (_v269_table _v270_maximizingIndex)))
    : Prop)))))) (fun (_v272_witnessIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v273_table :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (PSigma
    (fun (_v274_maximizingIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((∀ (_v275_comparisonIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v273_table _v275_comparisonIndex) (_v273_table _v274_maximizingIndex)))
    : Prop))) _v272_witnessIndex))) (fun (_v276_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v281_previousTrial : (∀ (_v277_witnessIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v276_previousTrialBound)),
    (∀ (_v278_table : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v276_previousTrialBound)), (PSigma (fun (_v279_maximizingIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v276_previousTrialBound)) => ((∀ (_v280_comparisonIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v276_previousTrialBound)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v278_table _v280_comparisonIndex)
    (_v278_table _v279_maximizingIndex))) : Prop)))))) => (fun (_v282_witnessIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v276_previousTrialBound))) => (fun (_v283_table : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v276_previousTrialBound))) => (maximizingWordClassData _v276_previousTrialBound _v283_table))))) _v1_numberOfBins)
    _v4_firstBin (fun (_v284_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_numberOfWords ((fun (_v285_bucket :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfBins)) => (fun (_v286_word :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_numberOfWords)) => (xmlSumElim% ((fun (_v287_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v286_word)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v285_bucket))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v288_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords
    _v286_word)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v285_bucket)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins (_v3_binsOfActualWords _v286_word))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_numberOfBins _v285_bucket)))))) _v284_row)))))

def ternaryWordPeakData (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (PSigma (fun (_v2_firstCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v3_secondCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v4_thirdCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v5_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstCopies _v3_secondCopies) _v4_thirdCopies) = _v1_length) (And
    (_v5_wordCount = (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length
    (fun (_v6_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (xmlSumElim% ((fun (_v7_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => _v2_firstCopies)) ((fun (_v8_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumElim% ((fun (_v9_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v3_secondCopies)) ((fun (_v10_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_symbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) : Prop)) => _v4_thirdCopies))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_symbol)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v6_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v5_wordCount)))))))))))) :=
  ((fun (_v21_enumerate : (∀ (_v11_defer : Unit), (PSigma (fun (_v12_firstCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v13_secondCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v14_thirdCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v15_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v12_firstCopies _v13_secondCopies) _v14_thirdCopies) = _v1_length) (And
    (_v15_wordCount = (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length
    (fun (_v16_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (xmlSumElim% ((fun (_v17_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v12_firstCopies)) ((fun (_v18_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v19_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v13_secondCopies)) ((fun (_v20_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => _v14_thirdCopies)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v15_wordCount)))))))))))))) => ((fun (_v22_first :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v23_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (fun (_v24_third : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (xmlSumElim% ((fun (_v25_yes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v22_first _v23_second) _v24_third) _v1_length)) => (xmlSumElim% ((fun
    (_v26_yes : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v1_length (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v22_first _v23_second) _v24_third))) => ((fun (_v27_lengthProof :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v22_first _v23_second)
    _v24_third) = _v1_length)) => ((fun (_v28_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v34_cardinality
    : (_v28_count = (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length
    (fun (_v29_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (xmlSumElim% ((fun (_v30_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v29_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v22_first)) ((fun (_v31_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v29_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v32_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v29_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v23_second)) ((fun (_v33_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v29_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => _v24_third)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v29_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v29_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) => (xmlSumElim% ((fun (_v35_yes :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v28_count)))
    => (PSigma.mk _v22_first (PSigma.mk _v23_second (PSigma.mk _v24_third (PSigma.mk _v28_count (And.intro _v27_lengthProof
    (And.intro _v34_cardinality _v35_yes)))))))) ((fun (_v36_no : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v28_count)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length))) => (_v21_enumerate Unit.unit)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v28_count)))))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length
    (fun (_v37_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (xmlSumElim% ((fun (_v38_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v37_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v22_first)) ((fun (_v39_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v37_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v40_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v37_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v23_second)) ((fun (_v41_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v37_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => _v24_third)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v37_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v37_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_antisymm
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v22_first _v23_second)
    _v24_third) _v1_length _v25_yes _v26_yes)))) ((fun (_v42_no : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v22_first _v23_second)
    _v24_third) _v1_length)) => (_v21_enumerate Unit.unit))) ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare
    _v1_length (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v22_first
    _v23_second) _v24_third)))))) ((fun (_v43_no : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT _v1_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v22_first _v23_second)
    _v24_third))) => (_v21_enumerate Unit.unit))) ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add _v22_first _v23_second)
    _v24_third) _v1_length)))))) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder _v1_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.divideWithRemainder
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun (_v44_unused : Unit) => ((fun (_v52_selectedWordWithEvidence
    : (PSigma (fun (_v45_selectedWord : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length) (fun (_v46_testedWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length)))
    => (xmlSumElim% ((fun (_v48_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)) ((fun (_v47_wordToClassify :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length)))
    => (ternaryWordBucket _v1_length _v47_wordToClassify)) _v46_testedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_length)) (ternaryWordBucket _v1_length _v45_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v50_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_length)) ((fun (_v49_wordToClassify : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length))) => (ternaryWordBucket _v1_length _v49_wordToClassify))
    _v46_testedWord)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_length)) (ternaryWordBucket _v1_length _v45_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_length)) ((fun (_v51_wordToClassify : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length))) => (ternaryWordBucket _v1_length _v51_wordToClassify))
    _v46_testedWord)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_length)) (ternaryWordBucket _v1_length _v45_selectedWord)))))))))))) => (ternaryWordCountWitnessData _v1_length
    (PSigma.fst _v52_selectedWordWithEvidence) (PSigma.snd _v52_selectedWordWithEvidence))) (wordInLargestBucketData
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length)
    (fun (_v53_wordToClassify : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length))) => (ternaryWordBucket _v1_length _v53_wordToClassify))
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivFrom (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length))) (PSigma (fun (_v54_firstCountOrdinal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_length))) (rdpc.MatrixMultiplicationExponent.FiniteData.natPow_positive
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingWordCounts

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

def boundedCatalyticTriplingCountedAllocationDataAtOrder (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_order
    : rdpc.MatrixMultiplicationExponent.PolynomialGrowth.DoublingOrder) (_v3_steps :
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
    : Prop))) (_v10_tripling : (PSigma (fun (_v9_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v9_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position)) (And ((PSigma.fst ((PSigma.fst _v4_recipe) _v5_position)) = (PSigma.fst ((PSigma.fst _v4_recipe) _v9_earlier)))
    (And ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd ((PSigma.fst _v4_recipe) _v5_position))))
    = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd ((PSigma.fst _v4_recipe) _v9_earlier)))) (PSigma.fst ((PSigma.fst _v4_recipe) _v5_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v4_recipe) _v5_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v9_earlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v9_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v5_position)))))))))))) : (BoundedTriplingAllocationDataAtOrder _v1_block _v2_order _v3_steps _v4_recipe _v5_position
    _v6_multiplicities) :=
  ((fun (_v12_earlierWithEvidence : (PSigma (fun (_v11_earlier : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v11_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position)) (And ((PSigma.fst ((PSigma.fst _v4_recipe) _v5_position)) = (PSigma.fst ((PSigma.fst _v4_recipe)
    _v11_earlier))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd ((PSigma.fst _v4_recipe)
    _v5_position)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd ((PSigma.fst _v4_recipe) _v11_earlier)))) (PSigma.fst ((PSigma.fst _v4_recipe) _v5_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v4_recipe) _v5_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe)
    _v11_earlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v4_recipe) _v11_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v4_recipe) _v5_position)))))))))))) => ((fun (_v22_firstCopiesWithEvidence : (PSigma (fun (_v13_firstCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v14_secondCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v15_thirdCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v16_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v13_firstCopies _v14_secondCopies) _v15_thirdCopies) = (_v6_multiplicities
    _v5_position)) (And (_v16_wordCount = (countedWordSize (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position) (fun (_v17_symbol :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (xmlSumElim% ((fun (_v18_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v17_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v13_firstCopies)) ((fun (_v19_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v17_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v20_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v17_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v14_secondCopies)) ((fun (_v21_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v17_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => _v15_thirdCopies)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v17_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v17_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v6_multiplicities _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v16_wordCount))))))))))))) => ((fun (_v31_secondCopiesWithEvidence :
    (PSigma (fun (_v23_secondCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v24_thirdCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v25_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst _v22_firstCopiesWithEvidence) _v23_secondCopies)
    _v24_thirdCopies) = (_v6_multiplicities _v5_position)) (And (_v25_wordCount = (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position) (fun (_v26_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (xmlSumElim% ((fun (_v27_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v26_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.fst _v22_firstCopiesWithEvidence))) ((fun (_v28_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v26_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v29_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v26_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    _v23_secondCopies)) ((fun (_v30_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v26_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => _v24_thirdCopies)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v26_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v26_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v6_multiplicities _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v25_wordCount))))))))))) => ((fun (_v39_thirdCopiesWithEvidence :
    (PSigma (fun (_v32_thirdCopies : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v33_wordCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst _v22_firstCopiesWithEvidence) (PSigma.fst
    _v31_secondCopiesWithEvidence)) _v32_thirdCopies) = (_v6_multiplicities _v5_position)) (And (_v33_wordCount = (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position) (fun (_v34_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (xmlSumElim% ((fun (_v35_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v34_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.fst _v22_firstCopiesWithEvidence))) ((fun (_v36_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v34_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v37_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v34_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (PSigma.fst
    _v31_secondCopiesWithEvidence))) ((fun (_v38_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v34_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => _v32_thirdCopies)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v34_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v34_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v6_multiplicities _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v33_wordCount))))))))) => ((fun (_v46_wordCountWithEvidence :
    (PSigma (fun (_v40_wordCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add (PSigma.fst
    _v22_firstCopiesWithEvidence) (PSigma.fst _v31_secondCopiesWithEvidence)) (PSigma.fst _v39_thirdCopiesWithEvidence)) =
    (_v6_multiplicities _v5_position)) (And (_v40_wordCount = (countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v6_multiplicities _v5_position) (fun (_v41_symbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (xmlSumElim% ((fun (_v42_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v41_symbol) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (PSigma.fst _v22_firstCopiesWithEvidence))) ((fun (_v43_unequal :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v41_symbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    → False) : Prop)) => (xmlSumElim% ((fun (_v44_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v41_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (PSigma.fst
    _v31_secondCopiesWithEvidence))) ((fun (_v45_unequal : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v41_symbol) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) :
    Prop)) => (PSigma.fst _v39_thirdCopiesWithEvidence))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v41_symbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v41_symbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v6_multiplicities _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v6_multiplicities _v5_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v40_wordCount))))))) => ((fun (_v50_preservedAllocation : (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun (_v47_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v47_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v6_multiplicities _v47_index))
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v47_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    (PSigma.fst _v12_earlierWithEvidence)) (_v6_multiplicities _v5_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v47_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) (PSigma.fst _v12_earlierWithEvidence)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_block) ((∀ (_v48_later :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))),
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v5_position)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v48_later)) → (((fun (_v49_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v49_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) _v5_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v6_multiplicities _v49_index))
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v49_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    (PSigma.fst _v12_earlierWithEvidence)) (_v6_multiplicities _v5_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v49_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) (PSigma.fst _v12_earlierWithEvidence)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v48_later) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    : Prop)) : Prop))) => ((fun (_v51_typedProof : (BoundedTriplingAllocationDataAtOrder _v1_block _v2_order _v3_steps _v4_recipe
    _v5_position _v6_multiplicities)) => _v51_typedProof) (PSigma.mk (PSigma.fst _v12_earlierWithEvidence) (PSigma.mk (PSigma.fst
    _v22_firstCopiesWithEvidence) (PSigma.mk (PSigma.fst _v31_secondCopiesWithEvidence) (PSigma.mk (PSigma.fst
    _v39_thirdCopiesWithEvidence) (PSigma.mk (PSigma.fst _v46_wordCountWithEvidence) (And.intro (And.left (PSigma.snd
    _v12_earlierWithEvidence)) (And.intro (And.left (And.right (PSigma.snd _v12_earlierWithEvidence))) (And.intro (And.left
    (And.right (And.right (PSigma.snd _v12_earlierWithEvidence)))) (And.intro (And.right (And.right (And.right (PSigma.snd
    _v12_earlierWithEvidence)))) (And.intro (And.left (PSigma.snd _v46_wordCountWithEvidence)) (And.intro (And.left (And.right
    (PSigma.snd _v46_wordCountWithEvidence))) (And.intro (And.right (And.right (PSigma.snd _v46_wordCountWithEvidence)))
    (And.intro (And.left _v50_preservedAllocation) (And.right _v50_preservedAllocation)))))))))))))))) (And.intro (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v6_multiplicities) (fun (_v52_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v52_rewriteNatural
    _v1_block)) (And.left _v8_allocation) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun (_v53_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v53_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v6_multiplicities _v53_index))
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v53_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    (PSigma.fst _v12_earlierWithEvidence)) (_v6_multiplicities _v5_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v53_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) (PSigma.fst _v12_earlierWithEvidence)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun
    (_v54_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v54_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v6_multiplicities _v54_index))
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v54_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    (PSigma.fst _v12_earlierWithEvidence)) (_v6_multiplicities _v5_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v54_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) (PSigma.fst _v12_earlierWithEvidence)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v55_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v55_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) (fun
    (_v56_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps))) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v56_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v5_position) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v6_multiplicities _v56_index))
    (TriplingAllocationArithmetic.natSelector (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v56_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    (PSigma.fst _v12_earlierWithEvidence)) (_v6_multiplicities _v5_position)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (TriplingAllocationArithmetic.natSelector
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v56_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_steps) (PSigma.fst _v12_earlierWithEvidence)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps) _v6_multiplicities) (And.left
    (TriplingAllocationArithmetic.tripling_allocation_preserved (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v6_multiplicities) _v5_position (PSigma.fst _v12_earlierWithEvidence) _v6_multiplicities (And.left (PSigma.snd
    _v12_earlierWithEvidence)) rfl (And.right _v8_allocation))))) (And.right
    (TriplingAllocationArithmetic.tripling_allocation_preserved (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_steps)
    _v6_multiplicities) _v5_position (PSigma.fst _v12_earlierWithEvidence) _v6_multiplicities (And.left (PSigma.snd
    _v12_earlierWithEvidence)) rfl (And.right _v8_allocation)))))) (PSigma.snd _v39_thirdCopiesWithEvidence))) (PSigma.snd
    _v31_secondCopiesWithEvidence))) (PSigma.snd _v22_firstCopiesWithEvidence))) (TriplingWordCounts.ternaryWordPeakData
    (_v6_multiplicities _v5_position)))) _v10_tripling)

def boundedCatalyticTriplingStepDataAtOrder (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type)
    (_v3_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_order :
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
    _v11_earlierPosition) _v6_recipe _v13_multiplicities)))))) (_v18_tripling : (PSigma (fun (_v17_earlier :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps))) => (And
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps) _v17_earlier)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position)) (And ((PSigma.fst ((PSigma.fst _v6_recipe) _v7_position)) = (PSigma.fst ((PSigma.fst _v6_recipe)
    _v17_earlier))) (And ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst (PSigma.snd ((PSigma.fst _v6_recipe)
    _v7_position)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd ((PSigma.fst _v6_recipe) _v17_earlier)))) (PSigma.fst ((PSigma.fst _v6_recipe) _v7_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul (PSigma.fst (PSigma.snd
    (PSigma.snd ((PSigma.fst _v6_recipe) _v7_position)))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe)
    _v17_earlier))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    (PSigma.snd (PSigma.snd ((PSigma.fst _v6_recipe) _v17_earlier))))) (PSigma.snd (PSigma.snd (PSigma.snd ((PSigma.fst
    _v6_recipe) _v7_position)))))))))))) : (CatalyticPrefixDataAtBlockAtOrder _v1_block _v2_K _v3_ring _v4_order _v5_steps
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_steps)
    _v7_position) _v6_recipe _v8_multiplicities) :=
  (applyBoundedCatalyticTriplingAllocationAtOrder _v1_block _v2_K _v3_ring _v4_order _v5_steps _v6_recipe _v7_position
    _v8_multiplicities _v10_allocation _v16_earlier (boundedCatalyticTriplingCountedAllocationDataAtOrder _v1_block _v4_order
    _v5_steps _v6_recipe _v7_position _v8_multiplicities _v10_allocation _v18_tripling))

opaque baselineTheEarlierRunCarriesTheAddedSquare (_v1_block : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_K : Type)
    (_v3_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v2_K)) (_v4_precision :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_recipeLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_prefix : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_diagonalSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_catalystSide : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v9_oldResult : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v10_addedSquare :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v11_oldMix : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep
    _v2_K)) (_v12_newMix : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v2_K)) (_v13_splitNewMix :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v2_K _v3_ring
    _v12_newMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare)))) (_v14_addedSquarePositive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v10_addedSquare)) (_v15_oldGeometry : (MixedCatalyticGeometryAtBlock _v1_block _v2_K _v3_ring _v4_precision _v5_recipeLength
    _v6_prefix _v7_diagonalSize _v8_catalystSide _v9_oldResult _v11_oldMix)) : (MixedCatalyticGeometryAtBlock _v1_block _v2_K
    _v3_ring _v4_precision _v5_recipeLength _v6_prefix _v7_diagonalSize _v8_catalystSide
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_oldResult _v10_addedSquare) _v12_newMix) :=
  (PSigma.mk (PSigma.fst _v15_oldGeometry) (PSigma.mk (fun (_v16_node : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (PSigma.fst _v15_oldGeometry)))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring ((PSigma.fst
    (PSigma.snd _v15_oldGeometry)) _v16_node)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v12_newMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring ((PSigma.fst
    (PSigma.snd _v15_oldGeometry)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v15_oldGeometry)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v12_newMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring _v11_oldMix
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare)))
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v12_newMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare))))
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring _v11_oldMix
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v12_newMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))))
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v12_newMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring _v11_oldMix
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v12_newMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring _v12_newMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v10_addedSquare)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v8_catalystSide))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) _v13_splitNewMix
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring _v11_oldMix
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate
    _v2_K _v3_ring _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring _v11_oldMix _v11_oldMix
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring _v11_oldMix) (packedProductSwap _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring _v11_oldMix
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v2_K
    _v3_ring _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare)))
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
    _v6_prefix)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    _v11_oldMix (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))) ((PSigma.fst (PSigma.snd _v15_oldGeometry))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (PSigma.fst _v15_oldGeometry)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v10_addedSquare) (PSigma.fst (PSigma.snd (PSigma.snd _v15_oldGeometry)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare)))) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    ((PSigma.fst (PSigma.snd _v15_oldGeometry))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v15_oldGeometry))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v10_addedSquare)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring _v9_oldResult)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_oldResult _v10_addedSquare))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    ((PSigma.fst (PSigma.snd _v15_oldGeometry))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v15_oldGeometry))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v10_addedSquare)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v9_oldResult) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring _v9_oldResult)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    ((PSigma.fst (PSigma.snd _v15_oldGeometry))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v15_oldGeometry))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v10_addedSquare)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v9_oldResult) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring _v9_oldResult)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionCompose _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    ((PSigma.fst (PSigma.snd _v15_oldGeometry))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v15_oldGeometry))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v10_addedSquare)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring _v9_oldResult)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring _v9_oldResult)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring ((PSigma.fst (PSigma.snd _v15_oldGeometry))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.finalPosition (PSigma.fst
    _v15_oldGeometry))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v9_oldResult) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd _v15_oldGeometry))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductAssociate _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring _v9_oldResult)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v9_oldResult) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v9_oldResult) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v9_oldResult)) (packedProductSwap _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v10_addedSquare))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductUnassociate _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v9_oldResult) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductRestriction _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring _v9_oldResult)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v9_oldResult _v10_addedSquare))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct
    _v2_K _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K
    _v3_ring _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare
    _v2_K _v3_ring _v8_catalystSide))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.SquareProducts.squareProductRestriction
    _v2_K _v3_ring _v9_oldResult _v10_addedSquare)
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionIdentity _v2_K
    _v3_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v2_K _v3_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedDiagonal _v2_K _v3_ring
    _v7_diagonalSize) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K
    _v3_ring _v8_catalystSide))))) (PSigma.mk (fun (_v17_stage : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (PSigma.fst
    _v15_oldGeometry))) => (thePredecessorPolynomialStagesCarryTheReturnedTriplingFactors _v2_K _v3_ring ((PSigma.fst (PSigma.snd
    _v15_oldGeometry)) (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.leftStagePosition
    (PSigma.fst _v15_oldGeometry) _v17_stage)) ((PSigma.fst (PSigma.snd _v15_oldGeometry))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (PSigma.fst _v15_oldGeometry) _v17_stage))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v2_K _v3_ring
    _v10_addedSquare) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) _v1_block)) ((PSigma.fst (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd _v15_oldGeometry))))) _v17_stage))) (And.intro (And.left (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    (PSigma.snd _v15_oldGeometry)))))) (And.intro (And.left (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v15_oldGeometry))))))) (And.intro (rdpc.MatrixMultiplicationExponent.FiniteData.natMulMono
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v9_oldResult
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v10_addedSquare
    (And.left (And.right (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd _v15_oldGeometry))))))))
    _v14_addedSquarePositive) (And.right (And.right (And.right (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd (PSigma.snd
    _v15_oldGeometry))))))))))))))))

opaque baselineTheCroppedCycle1IsItsDot (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_chosenWidthPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v4_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v4_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v5_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v7_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v6_second _v7_third)))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v8_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v9_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v10_second _v11_third))))))))) (fun (_v16_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v13_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v14_second _v15_third)))))))))))) => _v16_croppedDotIndex) (fun (_v21_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v17_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v17_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v18_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v19_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v20_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v19_second _v20_third)))))))))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v26_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v22_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v22_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v23_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v24_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v25_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v24_second _v25_third)))))))))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v26_croppedDotIndex) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v27_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v26_croppedDotIndex))
    _v27_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v26_croppedDotIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun (_v28_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v29_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v29_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))) (fun (_v34_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v30_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v30_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v31_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v32_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v33_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v32_second _v33_third)))))))))))) => (fun (_v39_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v35_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v35_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v36_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v37_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v38_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v37_second _v38_third)))))))))))) => (fun (_v44_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v40_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v41_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v42_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v43_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v42_second _v43_third)))))))))))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v45_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v45_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v46_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v47_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) (fun (_v48_replaceCoordinate : _v1_K)
    => (@Eq _v1_K _v48_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v49_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v49_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v50_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v50_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v51_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v51_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first _v44_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first _v44_third) (fun
    (_v52_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v53_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v53_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v54_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v54_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v55_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v55_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) _v52_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) (fun (_v56_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v57_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v57_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v58_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v58_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v59_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v59_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) _v56_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v60_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v60_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v61_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v61_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v62_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v62_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) (fun (_v63_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v64_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v64_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v65_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v65_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v66_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v66_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) _v63_replaceCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v67_replaceCoordinate : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v68_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v68_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v69_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v69_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v70_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v70_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v67_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v71_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v71_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v72_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v72_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v73_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v73_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v74_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v74_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v75_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v75_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v76_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v76_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))) (fun (_v77_replaceCoordinate :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v78_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v78_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v79_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v79_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v80_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v80_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) _v77_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v81_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v81_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v82_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v82_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v83_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v83_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first _v44_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first _v44_third) (fun
    (_v84_replaceCoordinate : _v1_K) => (@Eq _v1_K _v84_replaceCoordinate (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first _v44_third))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third))
    (triplingKroneckerAxesReadTheExactFiniteOrdinals _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first _v44_third))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first _v44_third) rfl))))))

opaque baselineTheCroppedCycle2IsItsDot (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_chosenWidthPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedSecondCycle _v1_K _v2_ring _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    ((fun (_v4_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v4_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v5_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v7_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v6_second _v7_third))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) ((fun (_v8_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v9_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v10_second _v11_third)))))))) (fun (_v16_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v12_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v13_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v14_second _v15_third))))))))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v21_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v17_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v17_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v18_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v19_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v20_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v19_second _v20_third))))))))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v21_croppedDotIndex) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v22_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v21_croppedDotIndex))
    _v22_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v21_croppedDotIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun (_v23_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v23_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v24_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v24_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))) (fun (_v29_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v25_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v25_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v26_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v27_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v28_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v27_second _v28_third))))))))))) => _v29_croppedDotIndex) (fun (_v34_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v30_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v30_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v31_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v32_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v33_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v32_second _v33_third))))))))))) => (fun (_v39_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v35_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v35_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v36_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v37_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v38_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v37_second _v38_third))))))))))) => (fun (_v44_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v40_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v41_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v42_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v43_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v42_second _v43_third))))))))))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v45_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v45_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v46_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v47_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) (fun (_v48_replaceCoordinate : _v1_K)
    => (@Eq _v1_K _v48_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v49_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v49_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v50_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v50_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v51_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v51_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second _v44_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third _v39_second) (fun
    (_v52_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v53_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v53_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v54_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v54_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v55_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v55_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) _v52_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) (fun (_v56_replaceCoordinate
    : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v57_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v57_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v58_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v58_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v59_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v59_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) _v56_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v60_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v60_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v61_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v61_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v62_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v62_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) (fun (_v63_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v64_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v64_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v65_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v65_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v66_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v66_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) _v63_replaceCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v67_replaceCoordinate : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v68_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v68_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v69_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v69_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v70_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v70_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v67_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v71_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v71_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v72_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v72_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v73_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v73_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v74_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v74_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v75_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v75_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v76_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v76_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))) (fun (_v77_replaceCoordinate :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v78_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v78_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v79_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v79_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v80_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v80_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) _v77_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v81_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v81_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v82_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v82_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v83_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v83_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third _v39_second) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third _v39_second) (fun
    (_v84_replaceCoordinate : _v1_K) => (@Eq _v1_K _v84_replaceCoordinate (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third _v39_second)))
    rfl (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second))
    (triplingKroneckerAxesReadTheExactFiniteOrdinals _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third _v39_second))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second _v44_third)
    (theTriplingAuxiliaryDeltaIsSymmetricInItsTwoEndpoints _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third _v39_second)))))))

opaque baselineTheCroppedCycle3IsItsDot (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_chosenWidthPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedThirdCycle _v1_K _v2_ring _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v4_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v4_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v5_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v7_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v6_second _v7_third))))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v8_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v9_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v10_second _v11_third)))))))))) (fun (_v16_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v13_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v14_second _v15_third))))))))))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v16_croppedDotIndex) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v16_croppedDotIndex))
    _v17_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v16_croppedDotIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun (_v18_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v19_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))) (fun (_v24_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v20_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v21_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v22_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v23_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v22_second _v23_third))))))))))))) => _v24_croppedDotIndex) (fun (_v29_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v25_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v25_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v26_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v27_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v28_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v27_second _v28_third))))))))))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v34_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v30_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v30_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v31_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v32_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v33_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v32_second _v33_third))))))))))))) => (fun (_v39_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v35_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v35_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v36_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v37_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v38_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v37_second _v38_third))))))))))))) => (fun (_v44_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v40_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v41_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v42_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v43_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v42_second _v43_third))))))))))))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v45_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v45_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v46_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v47_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) (fun (_v48_replaceCoordinate : _v1_K)
    => (@Eq _v1_K _v48_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v49_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v49_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v50_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v50_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v51_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v51_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first _v39_second) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second _v34_first) (fun
    (_v52_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v53_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v53_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v54_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v54_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v55_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v55_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) _v52_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) (fun (_v56_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v57_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v57_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v58_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v58_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v59_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v59_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) _v56_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v60_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v60_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v61_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v61_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v62_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v62_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) (fun (_v63_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v64_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v64_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v65_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v65_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v66_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v66_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))) _v63_replaceCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v67_replaceCoordinate : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v68_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v68_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v69_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v69_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v70_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v70_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v67_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v71_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v71_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v72_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v72_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v73_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v73_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v74_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v74_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v75_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v75_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v76_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v76_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))) (fun (_v77_replaceCoordinate :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v78_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v78_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v79_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v79_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v80_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v80_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) _v77_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v3_chosenWidthPredecessor rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v81_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v81_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v3_chosenWidthPredecessor (fun (_v82_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v82_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v83_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v83_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_chosenWidthPredecessor
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second _v34_first) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second _v34_first) (fun
    (_v84_replaceCoordinate : _v1_K) => (@Eq _v1_K _v84_replaceCoordinate (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second _v34_first)))
    rfl (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first))
    (triplingKroneckerAxesReadTheExactFiniteOrdinals _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second _v34_first))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first _v39_second)
    (theTriplingAuxiliaryDeltaIsSymmetricInItsTwoEndpoints _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second _v34_first)))))))

opaque baselineTheCroppedCycle4IsItsDot (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_chosenWidthPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedFirstCycle _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor)
    ((fun (_v4_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v4_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v5_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v7_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v6_second _v7_third))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedFirstCycle _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) ((fun (_v8_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) =>
    _v8_typedProof) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun
    (_v9_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v10_second _v11_third)))))))) (fun (_v16_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v12_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v13_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v14_second _v15_third))))))))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v21_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v17_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v17_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v18_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v19_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v20_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v19_second _v20_third))))))))))) => _v21_croppedDotIndex) (fun (_v26_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v22_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v22_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v23_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v24_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v25_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v24_second _v25_third))))))))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v26_croppedDotIndex) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v27_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v26_croppedDotIndex))
    _v27_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v26_croppedDotIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun (_v28_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v28_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v29_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v29_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))) (fun (_v34_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v30_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v30_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v31_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v32_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v33_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v32_second _v33_third))))))))))) => (fun (_v39_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v35_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v35_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v36_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v37_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v38_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v37_second _v38_third))))))))))) => (fun (_v44_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v40_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v41_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v42_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v43_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v42_second _v43_third))))))))))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v45_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v45_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v46_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v47_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) (fun (_v48_replaceCoordinate : _v1_K)
    => (@Eq _v1_K _v48_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v49_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v49_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v50_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v50_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v51_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v51_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second _v44_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second _v44_third) (fun
    (_v52_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v53_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v53_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v54_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v54_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v55_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v55_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) _v52_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) (fun (_v56_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v57_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v57_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v58_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v58_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v59_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v59_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) _v56_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v60_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v60_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v61_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v61_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v62_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v62_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) (fun (_v63_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v64_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v64_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v65_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v65_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v66_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v66_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) _v63_replaceCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) (fun (_v67_replaceCoordinate
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v68_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v68_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v69_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v69_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v70_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v70_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v67_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v71_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v71_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v72_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v72_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v73_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v73_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v74_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v74_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v75_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v75_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v76_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v76_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))) (fun (_v77_replaceCoordinate :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v78_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v78_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v79_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v79_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v80_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v80_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) _v77_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v81_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) _v81_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v82_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v82_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v83_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v83_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second _v44_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second _v44_third) (fun
    (_v84_replaceCoordinate : _v1_K) => (@Eq _v1_K _v84_replaceCoordinate (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second _v44_third)))
    rfl (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third))
    (triplingKroneckerAxesReadTheExactFiniteOrdinals _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second _v44_third))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second _v44_third) rfl))))))

opaque baselineTheCroppedCycle5IsItsDot (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_chosenWidthPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedSecondCycle _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor)
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v4_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v4_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v5_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v7_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v6_second _v7_third))))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedSecondCycle _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring
    ((fun (_v8_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v9_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v10_second _v11_third)))))))))) (fun (_v16_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v13_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v14_second _v15_third))))))))))))) => _v16_croppedDotIndex) (fun (_v21_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v17_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v17_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v18_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v19_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v20_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v19_second _v20_third))))))))))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v21_croppedDotIndex) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v22_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v21_croppedDotIndex))
    _v22_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v21_croppedDotIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun (_v23_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v23_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v24_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v24_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))) (fun (_v29_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v25_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v25_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v26_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v27_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v28_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v27_second _v28_third))))))))))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v34_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v30_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v30_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v31_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v32_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v33_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v32_second _v33_third))))))))))))) => (fun (_v39_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v35_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v35_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v36_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v37_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v38_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v37_second _v38_third))))))))))))) => (fun (_v44_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v40_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v41_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v42_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v43_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v42_second _v43_third))))))))))))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v45_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v45_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v46_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v47_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) (fun (_v48_replaceCoordinate : _v1_K)
    => (@Eq _v1_K _v48_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v49_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v49_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v50_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v50_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v51_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v51_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first _v39_second) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first _v39_second) (fun
    (_v52_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v53_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v53_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v54_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v54_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v55_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v55_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) _v52_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) (fun (_v56_replaceCoordinate
    : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v57_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v57_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v58_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v58_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v59_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v59_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) _v56_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v60_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v60_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v61_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v61_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v62_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v62_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) (fun (_v63_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v64_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v64_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v65_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v65_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v66_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v66_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) _v63_replaceCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) (fun (_v67_replaceCoordinate :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v68_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v68_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v69_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v69_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v70_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v70_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v67_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v71_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v71_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v72_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v72_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v73_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v73_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v74_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v74_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v75_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v75_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v76_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v76_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))) (fun (_v77_replaceCoordinate :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v78_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v78_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v79_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v79_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v80_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v80_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) _v77_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v81_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second)) _v81_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v39_second) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v82_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v82_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v83_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v83_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first _v39_second) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first _v39_second) (fun
    (_v84_replaceCoordinate : _v1_K) => (@Eq _v1_K _v84_replaceCoordinate (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first _v39_second)))
    rfl (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v39_second))
    (triplingKroneckerAxesReadTheExactFiniteOrdinals _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first _v39_second))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first _v39_second) rfl))))))

opaque baselineTheCroppedCycle6IsItsDot (_v1_K : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_K)) (_v3_chosenWidthPredecessor : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (packedBalancedThirdCycle _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor)
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v4_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v4_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v5_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v6_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v7_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v6_second _v7_third)))))))))) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (packedBalancedThirdCycle _v1_K _v2_ring rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v8_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v9_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v10_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v11_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v10_second _v11_third))))))))) (fun (_v16_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v13_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v14_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v15_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v14_second _v15_third)))))))))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v16_croppedDotIndex) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v17_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v16_croppedDotIndex))
    _v17_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v16_croppedDotIndex)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun (_v18_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v18_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v19_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v19_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))) (fun (_v24_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v20_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v21_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v22_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v23_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v22_second _v23_third)))))))))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v29_croppedDotIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v25_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v25_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v26_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v27_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v28_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v27_second _v28_third)))))))))))) => _v29_croppedDotIndex) (fun (_v34_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v30_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v30_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v31_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v32_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v33_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v32_second _v33_third)))))))))))) => (fun (_v39_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v35_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v35_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v36_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v37_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v38_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v37_second _v38_third)))))))))))) => (fun (_v44_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v40_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v40_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v41_unused :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun (_v42_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor))) => (fun (_v43_third : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor))) =>
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v42_second _v43_third)))))))))))) => (@Eq.ndrec _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v45_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v45_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v46_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v46_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v47_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) (fun (_v48_replaceCoordinate : _v1_K)
    => (@Eq _v1_K _v48_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v49_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v49_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v50_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v50_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v51_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v51_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first _v44_third) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third _v34_first) (fun
    (_v52_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v53_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v53_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v54_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v54_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v55_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v55_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) _v52_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) (fun (_v56_replaceCoordinate :
    _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v57_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v57_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v58_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v58_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v59_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v59_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) _v56_replaceCoordinate)) (@Eq.ndrec
    _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v60_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v60_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v61_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v61_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v62_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v62_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) (fun (_v63_replaceCoordinate : _v1_K)
    => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v64_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v64_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v65_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v65_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v66_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v66_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))) _v63_replaceCoordinate)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third)) (fun (_v67_replaceCoordinate :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v68_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v68_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v69_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v69_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v70_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v70_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    _v67_replaceCoordinate (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v71_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v71_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v72_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v72_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v73_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v73_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor))))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third)))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v74_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v74_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v75_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v75_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v76_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v76_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))) (fun (_v77_replaceCoordinate :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v78_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v78_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v79_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v79_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v80_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v80_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) _v77_replaceCoordinate))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) (fun (_v81_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first)) _v81_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_lt (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v34_first) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v3_chosenWidthPredecessor (fun
    (_v82_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v82_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v3_chosenWidthPredecessor) (fun (_v83_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v83_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v3_chosenWidthPredecessor))) rfl _v3_chosenWidthPredecessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v3_chosenWidthPredecessor)))))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third _v34_first) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third _v34_first) (fun
    (_v84_replaceCoordinate : _v1_K) => (@Eq _v1_K _v84_replaceCoordinate (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v44_third _v34_first))) rfl
    (rdpc.MatrixMultiplicationExponent.PolynomialGrowth.FiniteConvolutionRank.convolutionDegreeCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first))
    (triplingKroneckerAxesReadTheExactFiniteOrdinals _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third _v34_first))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v3_chosenWidthPredecessor) _v34_first _v44_third)
    (theTriplingAuxiliaryDeltaIsSymmetricInItsTwoEndpoints _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v3_chosenWidthPredecessor) _v44_third _v34_first)))))))

opaque baselineTheThreeExactDotFactorsFormTheirSquare (_v1_K : Type) (_v2_ring :
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_K)) (_v3_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.PackedRestriction _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v4_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v4_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v5_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v6_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v7_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v6_second _v7_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v8_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v8_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v9_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v10_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v11_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v10_second _v11_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v12_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v12_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v13_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v14_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v15_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v14_second _v15_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_width)) :=
  (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedRestrictionPullback _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v16_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v16_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v17_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v18_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v19_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v18_second _v19_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v20_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v20_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v21_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v22_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v23_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v22_second _v23_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v24_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v24_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v25_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v26_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v27_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v26_second _v27_third)))))))))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_width) (fun
    (_v28_matrixAxis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_width))))
    => ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v29_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v29_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v30_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v31_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v32_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v31_second _v32_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v33_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v33_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v34_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v35_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v36_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v35_second _v36_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v37_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v37_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v38_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v39_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v40_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v39_second _v40_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v41_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v41_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v42_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v43_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v44_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v43_second _v44_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v45_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v45_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v46_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v47_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v48_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v47_second _v48_third))))))))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v28_matrixAxis)))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v28_matrixAxis))))) (fun
    (_v49_matrixAxis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_width))))
    => ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v50_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v50_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v51_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v52_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v53_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v52_second _v53_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v54_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v54_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v55_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v56_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v57_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v56_second _v57_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v58_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v58_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v59_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v60_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v61_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v60_second _v61_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v62_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v62_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v63_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v64_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v65_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v64_second _v65_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v66_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v66_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v67_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v68_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v69_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v68_second _v69_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v49_matrixAxis))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v49_matrixAxis))))) (fun
    (_v70_matrixAxis : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_width))))
    => ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v71_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v71_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v72_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v73_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v74_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v73_second _v74_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v75_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v75_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v76_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v77_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v78_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v77_second _v78_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v79_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v79_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v80_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v81_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v82_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v81_second _v82_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v83_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v83_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v84_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v85_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v86_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v85_second _v86_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v87_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v87_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v88_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v89_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v90_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v89_second _v90_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v70_matrixAxis)) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v70_matrixAxis))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v91_matrixFirst : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_width))))
    => (fun (_v92_matrixSecond : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_width))))
    => (fun (_v93_matrixThird : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_width))))
    => (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v94_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v94_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v95_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v96_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v97_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v96_second _v97_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v98_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v98_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v99_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v100_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v101_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v100_second _v101_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v102_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v102_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v103_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v104_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v105_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v104_second _v105_third))))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v106_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v106_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v107_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v108_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v109_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v108_second _v109_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v110_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v110_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v111_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v112_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v113_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v112_second _v113_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v114_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v114_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v115_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v116_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v117_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v116_second _v117_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v118_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v118_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v119_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v120_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v121_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v120_second _v121_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v122_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v122_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v123_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v124_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v125_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v124_second _v125_third))))))))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v126_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v126_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v127_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v128_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v129_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v128_second _v129_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v130_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v130_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v131_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v132_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v133_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v132_second _v133_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v134_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v134_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v135_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v136_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v137_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v136_second _v137_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v138_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v138_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v139_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v140_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v141_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v140_second _v141_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v142_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v142_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v143_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v144_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v145_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v144_second _v145_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v146_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v146_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v147_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v148_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v149_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v148_second _v149_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v150_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v150_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v151_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v152_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v153_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v152_second _v153_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v154_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v154_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v155_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v156_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v157_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v156_second _v157_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v158_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v158_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v159_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v160_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v161_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v160_second _v161_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v162_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v162_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v163_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v164_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v165_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v164_second _v165_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v166_replaceCoordinate : _v1_K) => (@Eq _v1_K _v166_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v167_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v167_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v168_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v169_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v170_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v169_second _v170_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v171_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v171_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v172_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v173_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v174_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v173_second _v174_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v175_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v175_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v176_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v177_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v178_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v177_second _v178_third))))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v179_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v179_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v180_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v181_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v182_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v181_second _v182_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v183_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v183_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v184_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v185_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v186_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v185_second _v186_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v187_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v187_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v188_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v189_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v190_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v189_second _v190_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v191_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v191_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v192_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v193_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v194_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v193_second _v194_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v195_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v195_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v196_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v197_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v198_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v197_second _v198_third))))))))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v199_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v199_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v200_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v201_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v202_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v201_second _v202_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v203_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v203_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v204_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v205_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v206_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v205_second _v206_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v207_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v207_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v208_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v209_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v210_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v209_second _v210_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v211_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v211_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v212_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v213_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v214_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v213_second _v214_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v215_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v215_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v216_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v217_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v218_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v217_second _v218_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v219_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v219_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v220_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v221_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v222_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v221_second _v222_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v223_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v223_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v224_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v225_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v226_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v225_second _v226_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v227_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v227_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v228_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v229_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v230_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v229_second _v230_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v231_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v231_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v232_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v233_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v234_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v233_second _v234_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v235_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v235_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v236_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v237_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v238_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v237_second _v238_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_width)
    _v91_matrixFirst _v92_matrixSecond _v93_matrixThird) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond)))) (fun
    (_v239_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v240_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v240_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v241_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v242_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v243_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v242_second _v243_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v244_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v244_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v245_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v246_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v247_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v246_second _v247_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v248_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v248_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v249_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v250_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v251_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v250_second _v251_third))))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v252_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v252_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v253_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v254_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v255_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v254_second _v255_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v256_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v256_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v257_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v258_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v259_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v258_second _v259_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v260_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v260_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v261_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v262_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v263_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v262_second _v263_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v264_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v264_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v265_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v266_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v267_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v266_second _v267_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v268_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v268_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v269_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v270_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v271_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v270_second _v271_third))))))))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v272_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v272_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v273_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v274_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v275_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v274_second _v275_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v276_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v276_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v277_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v278_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v279_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v278_second _v279_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v280_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v280_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v281_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v282_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v283_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v282_second _v283_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v284_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v284_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v285_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v286_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v287_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v286_second _v287_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v288_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v288_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v289_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v290_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v291_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v290_second _v291_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v292_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v292_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v293_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v294_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v295_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v294_second _v295_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v296_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v296_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v297_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v298_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v299_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v298_second _v299_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v300_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v300_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v301_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v302_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v303_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v302_second _v303_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v304_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v304_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v305_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v306_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v307_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v306_second _v307_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v308_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v308_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v309_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v310_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v311_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v310_second _v311_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v239_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_width (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width
    _v3_width)) _v92_matrixSecond)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_width _v3_width)) _v93_matrixThird))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width))
    _v91_matrixFirst)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width
    _v3_width)) _v93_matrixThird)))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width))
    _v92_matrixSecond)))) (fun (_v312_replaceCoordinate : _v1_K) => (@Eq _v1_K
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v313_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v313_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v314_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v315_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v316_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v315_second _v316_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v317_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v317_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v318_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v319_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v320_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v319_second _v320_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v321_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v321_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v322_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v323_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v324_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v323_second _v324_third))))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v325_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v325_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v326_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v327_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v328_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v327_second _v328_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v329_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v329_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v330_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v331_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v332_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v331_second _v332_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v333_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v333_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v334_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v335_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v336_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v335_second _v336_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v337_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v337_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v338_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v339_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v340_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v339_second _v340_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v341_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v341_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v342_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v343_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v344_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v343_second _v344_third))))))))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v345_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v345_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v346_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v347_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v348_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v347_second _v348_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v349_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v349_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v350_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v351_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v352_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v351_second _v352_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v353_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v353_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v354_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v355_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v356_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v355_second _v356_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v357_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v357_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v358_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v359_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v360_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v359_second _v360_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v361_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v361_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v362_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v363_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v364_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v363_second _v364_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v365_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v365_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v366_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v367_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v368_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v367_second _v368_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v369_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v369_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v370_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v371_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v372_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v371_second _v372_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v373_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v373_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v374_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v375_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v376_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v375_second _v376_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v377_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v377_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v378_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v379_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v380_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v379_second _v380_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v381_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v381_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v382_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v383_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v384_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v383_second _v384_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v312_replaceCoordinate)) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v385_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v385_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v386_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v387_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v388_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v387_second _v388_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v389_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v389_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v390_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v391_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v392_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v391_second _v392_third)))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v393_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v393_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v394_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v395_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v396_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v395_second _v396_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v397_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v397_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v398_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v399_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v400_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v399_second _v400_third))))))))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K ((fun (_v401_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v401_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_width (PSigma.mk _v3_width (fun (_v402_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v403_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v404_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v403_second _v404_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v405_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v405_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v406_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v407_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v408_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v407_second _v408_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K ((fun (_v409_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v409_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_width (PSigma.mk _v3_width (fun (_v410_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v411_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v412_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v411_second _v412_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v413_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v413_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v414_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v415_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v416_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v415_second _v416_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v417_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v417_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v418_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v419_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v420_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v419_second _v420_third)))))))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v421_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v422_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v422_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v423_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v424_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v425_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v424_second _v425_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v426_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v426_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v427_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v428_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v429_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v428_second _v429_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v430_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v430_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v431_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v432_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v433_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v432_second _v433_third))))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun (_v434_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v434_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v435_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v436_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v437_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v436_second _v437_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v438_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v438_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v439_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v440_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v441_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v440_second _v441_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v442_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v442_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v443_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v444_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v445_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v444_second _v445_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v446_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v446_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v447_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v448_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v449_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v448_second _v449_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v450_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v450_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v451_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v452_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v453_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v452_second _v453_third))))))))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)))) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v454_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v454_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v455_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v456_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v457_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v456_second _v457_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v458_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v458_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v459_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v460_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v461_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v460_second _v461_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v462_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v462_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v463_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v464_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v465_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v464_second _v465_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K ((fun
    (_v466_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v466_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v467_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v468_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v469_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v468_second _v469_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v470_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v470_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v471_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v472_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v473_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v472_second _v473_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))))
    ((PSigma.fst (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v474_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v474_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v475_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v476_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v477_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v476_second _v477_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v478_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v478_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v479_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v480_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v481_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v480_second _v481_third))))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedLastTwoAxes _v1_K _v2_ring (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v482_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v482_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v483_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v484_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v485_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v484_second _v485_third)))))))))))))) (PSigma.mk ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K ((fun
    (_v486_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v486_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v487_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v488_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v489_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v488_second _v489_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v490_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v490_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v491_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v492_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v493_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v492_second _v493_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v421_replaceCoordinate))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductCoefficient _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v494_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v494_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v495_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v496_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v497_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v496_second _v497_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v498_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v498_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v499_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v500_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v501_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v500_second _v501_third)))))))))) (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v502_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v502_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v503_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v504_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v505_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v504_second _v505_third)))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v506_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v506_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v507_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v508_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v509_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v508_second _v509_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v510_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v510_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v511_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v512_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v513_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v512_second _v513_third))))))))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K ((fun (_v514_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v514_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_width (PSigma.mk _v3_width (fun (_v515_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v516_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v517_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v516_second _v517_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v518_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v518_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v519_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v520_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v521_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v520_second _v521_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K ((fun (_v522_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v522_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_width (PSigma.mk _v3_width (fun (_v523_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v524_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v525_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v524_second _v525_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v526_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v526_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v527_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v528_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v529_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v528_second _v529_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird))))
    (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width))
    _v91_matrixFirst)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width
    _v3_width)) _v92_matrixSecond)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_width (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width
    _v3_width)) _v92_matrixSecond)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_width _v3_width)) _v93_matrixThird))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width))
    _v91_matrixFirst)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width
    _v3_width)) _v93_matrixThird)))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width))
    _v92_matrixSecond)))) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v530_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v530_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v531_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v532_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v533_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v532_second _v533_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v534_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v534_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v535_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v536_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v537_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v536_second _v537_third)))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v538_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v538_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v539_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v540_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v541_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v540_second _v541_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v542_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v542_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v543_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v544_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v545_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v544_second _v545_third))))))))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K ((fun (_v546_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v546_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_width (PSigma.mk _v3_width (fun (_v547_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v548_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v549_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v548_second _v549_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v550_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v550_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v551_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v552_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v553_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v552_second _v553_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K ((fun (_v554_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v554_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_width (PSigma.mk _v3_width (fun (_v555_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v556_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v557_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v556_second _v557_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v558_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v558_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v559_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v560_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v561_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v560_second _v561_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird))))) (fun
    (_v562_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedProduct _v1_K _v2_ring ((fun
    (_v563_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v563_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v564_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v565_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v566_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v565_second _v566_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v567_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v567_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v568_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v569_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v570_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v569_second _v570_third)))))))))) ((PSigma.fst (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K ((fun
    (_v571_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v571_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v572_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v573_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v574_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v573_second _v574_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.xDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v575_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v575_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v576_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v577_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v578_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v577_second _v578_third))))))))))))) (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.yDim
    _v1_K ((fun (_v579_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v579_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_width (PSigma.mk _v3_width (fun (_v580_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v581_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v582_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v581_second _v582_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.yDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v583_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v583_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v584_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v585_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v586_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v585_second _v586_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((PSigma.fst
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (rdpc.MatrixMultiplicationExponent.TensorData.zDim
    _v1_K ((fun (_v587_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v587_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_width (PSigma.mk _v3_width (fun (_v588_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v589_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v590_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v589_second _v590_third))))))))) (rdpc.MatrixMultiplicationExponent.TensorData.zDim _v1_K
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v591_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v591_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v592_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v593_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v594_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v593_second _v594_third))))))))))))) (PSigma.mk (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)))))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v595_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v595_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v596_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v597_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v598_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v597_second _v598_third)))))))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring _v562_replaceCoordinate
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedLastTwoAxes _v1_K _v2_ring
    (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v599_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v599_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v600_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v601_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v602_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v601_second _v602_third)))))))))) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K ((fun (_v603_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v603_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_width (PSigma.mk _v3_width (fun (_v604_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v605_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v606_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v605_second _v606_third)))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)))
    (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun
    (_v607_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v607_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v608_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v609_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v610_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v609_second _v610_third))))))))) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird))))
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.PackedRestrictions.packedProductCoefficient _v1_K
    _v2_ring ((fun (_v611_typedProof : (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v611_typedProof)
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (PSigma.mk _v3_width (PSigma.mk _v3_width (fun (_v612_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v613_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v614_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v613_second _v614_third)))))))) (swapTheActualPackedFirstTwoAxes _v1_K _v2_ring ((fun (_v615_typedProof :
    (rdpc.MatrixMultiplicationExponent.TensorData.TensorRep _v1_K)) => _v615_typedProof) (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.mk
    _v3_width (PSigma.mk _v3_width (fun (_v616_unused : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (fun
    (_v617_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (fun (_v618_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_width)) => (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K
    _v2_ring _v3_width _v617_second _v618_third))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width))
    _v91_matrixFirst)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K
    _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond))))
    (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird))) (fun
    (_v619_replaceCoordinate : _v1_K) => (@Eq _v1_K (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_width (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width
    _v3_width)) _v92_matrixSecond)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_width _v3_width)) _v93_matrixThird))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width))
    _v91_matrixFirst)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width
    _v3_width)) _v93_matrixThird)))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width))
    _v92_matrixSecond)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_width (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width
    _v3_width)) _v92_matrixSecond)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_width _v3_width)) _v93_matrixThird))) _v619_replaceCoordinate) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_width (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width
    _v3_width)) _v91_matrixFirst)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_width _v3_width)) _v92_matrixSecond)))))) rfl (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring
    _v3_width (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width))
    _v93_matrixThird)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width
    _v3_width)) _v91_matrixFirst))) (theTriplingAuxiliaryDeltaIsSymmetricInItsTwoEndpoints _v1_K _v2_ring _v3_width (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width))
    _v93_matrixThird))))) (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_width)
    _v91_matrixFirst _v92_matrixSecond _v93_matrixThird) (@Eq.ndrec _v1_K (rdpc.MatrixMultiplicationExponent.TensorData.repTensor
    _v1_K (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring
    _v3_width) _v91_matrixFirst _v92_matrixSecond _v93_matrixThird) (fun (_v620_replaceCoordinate : _v1_K) => (@Eq _v1_K
    _v620_replaceCoordinate (rdpc.MatrixMultiplicationExponent.TensorData.repTensor _v1_K
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.ScheduleData.packedSquare _v1_K _v2_ring _v3_width)
    _v91_matrixFirst _v92_matrixSecond _v93_matrixThird))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_K _v2_ring (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta
    _v1_K _v2_ring _v3_width (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width
    _v3_width)) _v92_matrixSecond)) (PSigma.snd ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv
    _v3_width _v3_width)) _v93_matrixThird))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width))
    _v93_matrixThird)) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width
    _v3_width)) _v91_matrixFirst)))) (rdpc.MatrixMultiplicationExponent.TensorCalculus.delta _v1_K _v2_ring _v3_width (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst))
    (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width))
    _v92_matrixSecond)))) (theThreeAuxiliaryDeltaTestsAreTheExactMatrixCoefficient _v1_K _v2_ring
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_width (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_width (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v92_matrixSecond)) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)))
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finEqual _v3_width (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v93_matrixThird)) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv _v3_width _v3_width)) _v91_matrixFirst)))))))))))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction

end
