import rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.Part23

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingWordCounts

def firstBinaryCountIndex (_v1_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_wordCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength))) : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_wordCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_wordCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_wordCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_wordCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v3_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_wordCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v3_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_wordCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_wordCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_wordLength (theTwoBinaryCountsExhaustTheWord _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_wordCode)))))

def twoSymbolMultiplicities (_v1_countOfFirstSymbol : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_countOfSecondSymbol :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) :=
  (fun (_v3_binarySymbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) => (xmlSumElim% ((fun (_v4_first :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_binarySymbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v1_countOfFirstSymbol)) ((fun (_v5_notFirst :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_binarySymbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => (xmlSumElim% ((fun (_v6_second
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_binarySymbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v2_countOfSecondSymbol)) ((fun (_v7_notSecond :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_binarySymbol) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_binarySymbol) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v3_binarySymbol) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))

def selectedBinaryMultiplicities (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_chosenWord :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) :=
  (twoSymbolMultiplicities (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_chosenWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_chosenWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))

theorem binaryMultiplicityTestMatchesFirstCountClass (_v1_wordLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_selectedWord : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength))) (_v3_wordBeingChecked :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength))) :
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v4_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v5_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v4_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v4_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v6_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v4_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v4_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v4_actualBit) ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v4_actualBit)))))) =
    (xmlSumElim% ((fun (_v7_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v8_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))))) :=
  (xmlSumRec% ((fun (_v146_equalityOutcome : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord))) → False) : Prop)))) =>
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v147_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v148_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v147_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v147_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v149_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v147_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v147_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v147_actualBit) ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v147_actualBit)))))) =
    (xmlSumElim% ((fun (_v150_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v151_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) ((fun (_v9_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v10_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v11_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v12_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v11_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v11_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v13_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v11_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v11_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v11_actualBit) ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v11_actualBit))))))
    _v10_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v14_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v15_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v16_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v15_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v15_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v17_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v15_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v15_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v15_actualBit) ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v15_actualBit))))))
    _v14_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun
    (_v18_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v19_inequalityReceipt : ((((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v21_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v22_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v21_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v21_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v23_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v21_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v21_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v21_actualBit) ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v21_actualBit))))))
    _v20_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun (_v24_equalityReceipt : ((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v25_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun (_v26_equalityReceipt : ((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v27_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v28_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v29_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v30_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v29_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v29_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v31_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v29_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v29_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v29_actualBit) ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v29_actualBit))))))
    _v28_rewriteNatural)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun (_v32_equalityReceipt : ((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v33_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (xmlSumElim% ((fun (_v34_equalityReceipt : ((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v35_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v36_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun
    (_v37_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v38_inequalityReceipt : ((((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim%
    ((fun (_v39_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v40_inequalityReceipt : ((((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v36_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun (_v41_equalityReceipt : ((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v42_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumRec%
    ((fun (_v50_equalityOutcome : (xmlCoproduct% (((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)))) => ((xmlSumElim% ((fun (_v51_equalityReceipt :
    ((countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v52_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v50_equalityOutcome)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun (_v43_equalNaturals : ((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => rfl))
    ((fun (_v44_differentNaturals : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v44_differentNaturals (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)) (fun (_v45_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v45_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) (fun (_v46_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v46_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) (fun (_v47_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)))) rfl (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v48_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v48_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_wordLength (theTwoBinaryCountsExhaustTheWord _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)) _v9_equalNaturals) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v49_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v49_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_wordLength (theTwoBinaryCountsExhaustTheWord _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord))))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (xmlSumElim% ((fun (_v53_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v54_inequalityReceipt : ((((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun (_v55_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun
    (_v56_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v57_inequalityReceipt : ((((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v55_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumRec% ((fun (_v68_equalityOutcome : (xmlCoproduct%
    (((countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (((((countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) :
    Prop)))) => ((xmlSumElim% ((fun (_v69_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v70_inequalityReceipt : ((((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v68_equalityOutcome)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun (_v58_equalNaturals : ((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => rfl))
    ((fun (_v59_differentNaturals : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v59_differentNaturals (cancelACommonNaturalInitialCount
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v60_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v60_rewriteNatural
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_wordLength (fun (_v61_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v61_rewriteNatural)) (theTwoBinaryCountsExhaustTheWord
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v62_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v62_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl _v1_wordLength (theTwoBinaryCountsExhaustTheWord
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)))) (countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord)) (fun (_v63_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v63_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) (fun (_v64_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v64_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) (fun (_v65_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v65_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)))) rfl (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v66_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v66_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_wordLength (theTwoBinaryCountsExhaustTheWord _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)) _v9_equalNaturals) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v67_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v67_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_wordLength (theTwoBinaryCountsExhaustTheWord _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord))))))))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rfl) (xmlSumElim% ((fun (_v71_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v72_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (xmlSumElim% ((fun (_v73_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v74_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord))))) (fun (_v75_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v75_rewriteNatural (xmlSumElim% ((fun (_v76_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v77_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumRec% ((fun (_v80_equalityOutcome : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord)))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord))) → False) : Prop)))) => ((xmlSumElim% ((fun (_v81_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v82_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v80_equalityOutcome)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) ((fun (_v78_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => rfl)) ((fun (_v79_differentNaturals : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord))) → False) : Prop)) => (@False.elim (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v79_differentNaturals _v9_equalNaturals))))))))) ((fun (_v83_differentNaturals :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord))) → False) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v84_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v85_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v86_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v85_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v85_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v87_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v85_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v85_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v85_actualBit) ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v85_actualBit))))))
    _v84_rewriteNatural)) (xmlSumRec% ((fun (_v130_equalityOutcome : (xmlCoproduct% (((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)))) =>
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v131_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v132_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v131_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v131_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v133_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v131_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v131_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v131_actualBit) ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v131_actualBit)))))) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun
    (_v88_equalNaturals : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v89_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v90_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v89_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v89_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v91_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v89_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v89_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v89_actualBit) ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v89_actualBit)))))) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v83_differentNaturals (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v92_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) _v92_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v93_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) _v93_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v94_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v94_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_wordLength (theTwoBinaryCountsExhaustTheWord _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked))))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v88_equalNaturals) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord)) (fun (_v95_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v95_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord)))) rfl (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_wordLength
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v96_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v96_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v1_wordLength (theTwoBinaryCountsExhaustTheWord _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord))))))))))) ((fun (_v97_differentNaturals : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun
    (_v98_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v99_inequalityReceipt : ((((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v100_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v101_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v102_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v101_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v101_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v103_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v101_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v101_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v101_actualBit) ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v101_actualBit))))))
    _v100_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun (_v104_equalityReceipt : ((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v105_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun (_v106_equalityReceipt : ((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v107_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v108_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v109_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v110_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v109_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v109_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v111_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v109_actualBit) = ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v109_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) _v109_actualBit) ((selectedBinaryMultiplicities _v1_wordLength _v2_selectedWord) _v109_actualBit))))))
    _v108_rewriteNatural)) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun
    (_v112_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v113_inequalityReceipt : ((((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (xmlSumElim% ((fun (_v114_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v115_inequalityReceipt : ((((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun (_v116_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun (_v117_equalityReceipt : ((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v118_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun (_v119_equalityReceipt : ((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v120_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v116_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (xmlSumElim% ((fun (_v121_equalityReceipt : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v122_inequalityReceipt : ((((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (xmlSumRec% ((fun (_v125_equalityOutcome : (xmlCoproduct% (((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)))) => ((xmlSumElim% ((fun (_v126_equalityReceipt :
    ((countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v127_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v125_equalityOutcome)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) ((fun
    (_v123_equalNaturals : ((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v97_differentNaturals _v123_equalNaturals)))) ((fun
    (_v124_differentNaturals : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) => rfl)))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.zero_mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (xmlSumElim% ((fun (_v128_equalityReceipt : ((countActualBinarySymbol
    _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v129_inequalityReceipt : ((((countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v3_wordBeingChecked) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (countActualBinarySymbol _v1_wordLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength _v3_wordBeingChecked)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_wordLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_wordLength
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (xmlSumElim% ((fun (_v134_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v135_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (xmlSumElim% ((fun (_v136_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v137_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord))))) (fun (_v138_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v138_rewriteNatural (xmlSumElim% ((fun (_v139_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v140_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord))))))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (xmlSumRec% ((fun (_v143_equalityOutcome :
    (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord)))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord))) → False) : Prop)))) => ((xmlSumElim% ((fun (_v144_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v145_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v143_equalityOutcome)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) ((fun (_v141_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v3_wordBeingChecked)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength) (firstBinaryCountIndex _v1_wordLength
    _v2_selectedWord)))) => (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (_v83_differentNaturals _v141_equalNaturals)))) ((fun (_v142_differentNaturals :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_wordLength) (firstBinaryCountIndex _v1_wordLength _v3_wordBeingChecked)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_wordLength)
    (firstBinaryCountIndex _v1_wordLength _v2_selectedWord))) → False) : Prop)) => rfl))))))))

def massOfDecodedBinaryWord (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_wordCode :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) (_v3_firstWeight :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_secondWeight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_wordCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_wordCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))

theorem scaleANaturalSumOnTheRight (_v1_numberOfValues : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_summands :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_numberOfValues))
    (_v3_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v1_numberOfValues (fun (_v4_weightedEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_numberOfValues)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v2_summands _v4_weightedEntry) _v3_scale))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_numberOfValues
    _v2_summands) _v3_scale)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v6_summands : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_trialBound)), (∀ (_v7_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v5_trialBound (fun
    (_v8_weightedEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_trialBound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v6_summands _v8_weightedEntry) _v7_scale))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v5_trialBound
    _v6_summands) _v7_scale))))) (fun (_v9_summands : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v10_scale :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v11_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v12_none :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v9_summands _v12_none) _v10_scale))) _v11_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_zero (fun (_v13_none : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v9_summands
    _v13_none) _v10_scale))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_summands)
    _v10_scale) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_summands)
    _v10_scale) (fun (_v14_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v14_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_summands)
    _v10_scale))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_scale) (fun (_v15_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_summands) _v10_scale) _v15_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_summands) (fun (_v16_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_summands) _v10_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v16_rewriteNatural _v10_scale))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_zero _v9_summands))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.zero_mul _v10_scale))))))
    (fun (_v17_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v21_previousTrial : (∀
    (_v18_summands : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v17_previousTrialBound)), (∀ (_v19_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v20_weightedEntry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v18_summands _v20_weightedEntry) _v19_scale))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound
    _v18_summands) _v19_scale))))) => (fun (_v22_summands : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound))) => (fun (_v23_scale : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_summands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v24_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v24_tailIndex))))) _v23_scale) (fun
    (_v25_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) (fun (_v26_weightedValue :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_summands _v26_weightedValue)
    _v23_scale))) _v25_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound)) _v23_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound
    (fun (_v27_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v27_tailIndex)))) _v23_scale)) (fun
    (_v28_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) (fun (_v29_weightedValue :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_summands _v29_weightedValue)
    _v23_scale))) _v28_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound)) _v23_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v30_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => ((fun (_v31_weightedValue :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_summands _v31_weightedValue)
    _v23_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v30_tailIndex))))) (fun
    (_v32_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) (fun (_v33_weightedValue :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_summands _v33_weightedValue)
    _v23_scale))) _v32_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ _v17_previousTrialBound (fun
    (_v34_weightedValue : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_summands _v34_weightedValue)
    _v23_scale))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (_v22_summands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound)) _v23_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound
    (fun (_v35_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v35_tailIndex)))) _v23_scale)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound
    (fun (_v36_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => ((fun
    (_v37_weightedValue : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_summands _v37_weightedValue)
    _v23_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v36_tailIndex)))) (fun
    (_v38_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_summands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) _v23_scale) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun
    (_v39_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => ((fun (_v40_weightedValue :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_summands _v40_weightedValue)
    _v23_scale)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v39_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound)) _v23_scale) _v38_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound
    (fun (_v41_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v41_tailIndex)))) _v23_scale)
    (_v21_previousTrial (fun (_v42_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) =>
    (_v22_summands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v42_tailIndex))) _v23_scale)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v43_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v43_tailIndex))))) _v23_scale) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_summands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v44_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v44_tailIndex))))) _v23_scale) (fun
    (_v45_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v45_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_summands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v46_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v46_tailIndex))))) _v23_scale))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound)) _v23_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound
    (fun (_v47_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v47_tailIndex)))) _v23_scale))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natMulAddRight (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v48_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v48_tailIndex)))) _v23_scale)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) _v22_summands) _v23_scale) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v49_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v49_tailIndex))))) (fun (_v50_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v51_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v51_tailIndex))))) _v23_scale)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v50_rewriteNatural _v23_scale))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound) _v22_summands) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound) _v22_summands) (fun (_v52_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v52_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) _v22_summands))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_summands (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v53_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v22_summands
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v53_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ _v17_previousTrialBound _v22_summands)))))))) _v1_numberOfValues)
    _v2_summands _v3_scale)

theorem binaryBucketMassIsItsWordCountTimesItsWeight (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_selectedWord : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) (_v3_firstWeight :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_secondWeight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) :
    ((actualFiniteWeightedClassMass _v1_length (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length) (fun (_v5_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (firstBinaryCountIndex _v1_length _v5_entry)) (fun
    (_v6_word : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (massOfDecodedBinaryWord _v1_length _v6_word
    _v3_firstWeight _v4_secondWeight)) (firstBinaryCountIndex _v1_length _v2_selectedWord)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length (selectedBinaryMultiplicities _v1_length _v2_selectedWord))
    (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight))) :=
  (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)
    (fun (_v7_weightedMembership : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.mul ((fun (_v8_membershipTest :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v9_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v10_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v8_membershipTest) _v9_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v9_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v11_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v8_membershipTest) _v9_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v9_actualBit)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v8_membershipTest) _v9_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v9_actualBit)))))))
    _v7_weightedMembership) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)))) (fun
    (_v12_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)
    (actualFiniteWeightedClassEntries _v1_length (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length) (fun (_v13_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (firstBinaryCountIndex _v1_length _v13_entry)) (fun
    (_v14_word : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (massOfDecodedBinaryWord _v1_length _v14_word
    _v3_firstWeight _v4_secondWeight)) (firstBinaryCountIndex _v1_length _v2_selectedWord))) _v12_rewriteNatural))
    (pointwiseCongruenceOfNaturalSums (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length) (actualFiniteWeightedClassEntries _v1_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)
    (fun (_v15_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (firstBinaryCountIndex _v1_length _v15_entry)) (fun
    (_v16_word : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (massOfDecodedBinaryWord _v1_length _v16_word
    _v3_firstWeight _v4_secondWeight)) (firstBinaryCountIndex _v1_length _v2_selectedWord)) (fun (_v17_weightedMembership :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    ((fun (_v18_membershipTest : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)))
    => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v19_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v20_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v18_membershipTest) _v19_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v19_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v21_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v18_membershipTest) _v19_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v19_actualBit)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v18_membershipTest) _v19_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v19_actualBit)))))))
    _v17_weightedMembership) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight))) (fun
    (_v22_wordInClass : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (xmlSumRec% ((fun (_v148_equalityOutcome :
    (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))) →
    False) : Prop)))) => (((actualFiniteWeightedClassEntries _v1_length (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length) (fun (_v149_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (firstBinaryCountIndex _v1_length _v149_entry)) (fun
    (_v150_word : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (massOfDecodedBinaryWord _v1_length _v150_word
    _v3_firstWeight _v4_secondWeight)) (firstBinaryCountIndex _v1_length _v2_selectedWord)) _v22_wordInClass) = ((fun
    (_v151_weightedMembership : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.mul ((fun (_v152_membershipTest :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v153_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v154_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v152_membershipTest) _v153_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v153_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v155_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v152_membershipTest) _v153_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v153_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v152_membershipTest) _v153_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v153_actualBit)))))))
    _v151_weightedMembership) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)))
    _v22_wordInClass)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))))
    ((fun (_v23_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight) (fun (_v24_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    ((actualFiniteWeightedClassEntries _v1_length (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length) (fun (_v25_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (firstBinaryCountIndex _v1_length _v25_entry)) (fun
    (_v26_word : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (massOfDecodedBinaryWord _v1_length _v26_word
    _v3_firstWeight _v4_secondWeight)) (firstBinaryCountIndex _v1_length _v2_selectedWord)) _v22_wordInClass)
    _v24_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (massOfDecodedBinaryWord _v1_length
    _v22_wordInClass _v3_firstWeight _v4_secondWeight) (fun (_v27_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    ((actualFiniteWeightedClassEntries _v1_length (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length) (fun (_v28_entry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (firstBinaryCountIndex _v1_length _v28_entry)) (fun
    (_v29_word : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (massOfDecodedBinaryWord _v1_length _v29_word
    _v3_firstWeight _v4_secondWeight)) (firstBinaryCountIndex _v1_length _v2_selectedWord)) _v22_wordInClass)
    _v27_rewriteNatural)) (xmlSumRec% ((fun (_v32_equalityOutcome : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))) →
    False) : Prop)))) => ((xmlSumElim% ((fun (_v33_selectedIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)))) => (massOfDecodedBinaryWord _v1_length _v22_wordInClass _v3_firstWeight
    _v4_secondWeight))) ((fun (_v34_unselectedIndex : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v32_equalityOutcome)) = (massOfDecodedBinaryWord _v1_length
    _v22_wordInClass _v3_firstWeight _v4_secondWeight)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))))
    ((fun (_v30_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)))) => rfl)) ((fun (_v31_differentNaturals :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))) →
    False) : Prop)) => (@False.elim (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (massOfDecodedBinaryWord _v1_length
    _v22_wordInClass _v3_firstWeight _v4_secondWeight)) (_v31_differentNaturals _v23_equalNaturals))))) (massOfDecodedBinaryWord
    _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v35_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v35_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v36_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v36_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v37_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    _v37_rewriteNatural))) rfl (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord)) (fun
    (_v38_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v38_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) (fun (_v39_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v39_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) (fun
    (_v40_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v40_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)))) rfl
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v41_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v41_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (countActualBinarySymbol
    _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_length
    (theTwoBinaryCountsExhaustTheWord _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)) _v23_equalNaturals) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v42_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v42_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (countActualBinarySymbol
    _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_length
    (theTwoBinaryCountsExhaustTheWord _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v43_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v43_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v44_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    _v44_rewriteNatural))) rfl (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (cancelACommonNaturalInitialCount (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun
    (_v45_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v45_rewriteNatural (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_length (fun (_v46_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v46_rewriteNatural)) (theTwoBinaryCountsExhaustTheWord _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.add (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v47_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v47_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) rfl _v1_length (theTwoBinaryCountsExhaustTheWord _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord)))) (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)) (fun (_v48_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v48_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) (fun
    (_v49_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v49_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) (fun (_v50_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v50_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)))) rfl (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v51_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v51_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (countActualBinarySymbol
    _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_length
    (theTwoBinaryCountsExhaustTheWord _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v22_wordInClass))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)) _v23_equalNaturals) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finiteIndexFromStrictBound_value
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.succLE (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v1_length
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (countActualBinarySymbol _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v52_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v52_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.Division.leftBoundBySum (countActualBinarySymbol
    _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v2_selectedWord) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v1_length
    (theTwoBinaryCountsExhaustTheWord _v1_length (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length _v2_selectedWord)))))))))))) ((fun (_v53_weightedMembership
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    ((fun (_v54_membershipTest : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)))
    => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v55_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v56_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v54_membershipTest) _v55_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v55_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v57_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v54_membershipTest) _v55_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v55_actualBit)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v54_membershipTest) _v55_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v55_actualBit)))))))
    _v53_weightedMembership) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)))
    _v22_wordInClass) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v58_weightedMembership :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    ((fun (_v59_membershipTest : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)))
    => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v60_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v61_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v59_membershipTest) _v60_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v60_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v62_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v59_membershipTest) _v60_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v60_actualBit)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v59_membershipTest) _v60_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v60_actualBit)))))))
    _v58_weightedMembership) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)))
    _v22_wordInClass) (fun (_v63_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v63_rewriteNatural ((fun (_v64_weightedMembership :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    ((fun (_v65_membershipTest : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)))
    => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v66_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v67_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v65_membershipTest) _v66_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v66_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v68_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v65_membershipTest) _v66_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v66_actualBit)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v65_membershipTest) _v66_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v66_actualBit)))))))
    _v64_weightedMembership) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)))
    _v22_wordInClass))) rfl (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)) (fun (_v69_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun
    (_v70_weightedMembership : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    ((fun (_v71_membershipTest : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)))
    => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v72_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v73_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v71_membershipTest) _v72_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v72_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v74_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v71_membershipTest) _v72_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v72_actualBit)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v71_membershipTest) _v72_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v72_actualBit)))))))
    _v70_weightedMembership) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)))
    _v22_wordInClass) _v69_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v75_membershipTest
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v76_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v77_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v75_membershipTest) _v76_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v76_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v78_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v75_membershipTest) _v76_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v76_actualBit)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v75_membershipTest) _v76_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v76_actualBit)))))))
    _v22_wordInClass) (fun (_v79_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul ((fun (_v80_membershipTest
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v81_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v82_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v80_membershipTest) _v81_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v81_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v83_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v80_membershipTest) _v81_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v81_actualBit)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v80_membershipTest) _v81_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v81_actualBit)))))))
    _v22_wordInClass) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v79_rewriteNatural (massOfDecodedBinaryWord _v1_length _v2_selectedWord
    _v3_firstWeight _v4_secondWeight)))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (xmlSumElim% ((fun (_v84_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v85_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord))))) (fun (_v86_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun
    (_v87_membershipTest : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v88_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v89_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v87_membershipTest) _v88_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v88_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v90_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v87_membershipTest) _v88_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v88_actualBit)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v87_membershipTest) _v88_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v88_actualBit)))))))
    _v22_wordInClass) _v86_rewriteNatural)) (binaryMultiplicityTestMatchesFirstCountClass _v1_length _v2_selectedWord
    _v22_wordInClass) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumRec% ((fun (_v93_equalityOutcome : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))) →
    False) : Prop)))) => ((xmlSumElim% ((fun (_v94_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v95_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v93_equalityOutcome)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)))) ((fun (_v91_equalNaturals :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord)))) =>
    rfl)) ((fun (_v92_differentNaturals : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord))) → False) : Prop)) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v92_differentNaturals _v23_equalNaturals)))))))
    (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.one_mul (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight
    _v4_secondWeight))))))) ((fun (_v96_differentNaturals : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord))) → False) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v97_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((actualFiniteWeightedClassEntries _v1_length
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)
    (fun (_v98_entry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (firstBinaryCountIndex _v1_length _v98_entry)) (fun
    (_v99_word : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (massOfDecodedBinaryWord _v1_length _v99_word
    _v3_firstWeight _v4_secondWeight)) (firstBinaryCountIndex _v1_length _v2_selectedWord)) _v22_wordInClass)
    _v97_rewriteNatural)) (xmlSumRec% ((fun (_v102_equalityOutcome : (xmlCoproduct%
    (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))) →
    False) : Prop)))) => ((xmlSumElim% ((fun (_v103_selectedIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)))) => (massOfDecodedBinaryWord _v1_length _v22_wordInClass _v3_firstWeight
    _v4_secondWeight))) ((fun (_v104_unselectedIndex : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v102_equalityOutcome)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))))
    ((fun (_v100_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)))) => (@False.elim ((massOfDecodedBinaryWord _v1_length _v22_wordInClass
    _v3_firstWeight _v4_secondWeight) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v96_differentNaturals
    _v100_equalNaturals)))) ((fun (_v101_differentNaturals : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord))) → False) : Prop)) => rfl))) ((fun (_v105_weightedMembership :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    ((fun (_v106_membershipTest : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)))
    => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v107_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v108_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v106_membershipTest) _v107_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v107_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v109_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v106_membershipTest) _v107_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v107_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v106_membershipTest) _v107_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v107_actualBit)))))))
    _v105_weightedMembership) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)))
    _v22_wordInClass) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v110_weightedMembership :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    ((fun (_v111_membershipTest : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)))
    => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v112_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v113_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v111_membershipTest) _v112_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v112_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v114_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v111_membershipTest) _v112_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v112_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v111_membershipTest) _v112_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v112_actualBit)))))))
    _v110_weightedMembership) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)))
    _v22_wordInClass) (fun (_v115_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v115_rewriteNatural ((fun (_v116_weightedMembership :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    ((fun (_v117_membershipTest : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)))
    => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v118_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v119_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v117_membershipTest) _v118_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v118_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v120_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v117_membershipTest) _v118_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v118_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v117_membershipTest) _v118_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v118_actualBit)))))))
    _v116_weightedMembership) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)))
    _v22_wordInClass))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight
    _v4_secondWeight)) (fun (_v121_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v122_weightedMembership :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) => (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    ((fun (_v123_membershipTest : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)))
    => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v124_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v125_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v123_membershipTest) _v124_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v124_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v126_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v123_membershipTest) _v124_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v124_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v123_membershipTest) _v124_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v124_actualBit)))))))
    _v122_weightedMembership) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)))
    _v22_wordInClass) _v121_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun
    (_v127_membershipTest : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v128_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v129_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v127_membershipTest) _v128_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v128_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v130_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v127_membershipTest) _v128_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v128_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v127_membershipTest) _v128_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v128_actualBit)))))))
    _v22_wordInClass) (fun (_v131_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul ((fun (_v132_membershipTest
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v133_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v134_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v132_membershipTest) _v133_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v133_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v135_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v132_membershipTest) _v133_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v133_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v132_membershipTest) _v133_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v133_actualBit)))))))
    _v22_wordInClass) (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v131_rewriteNatural (massOfDecodedBinaryWord _v1_length _v2_selectedWord
    _v3_firstWeight _v4_secondWeight)))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (xmlSumElim% ((fun (_v136_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v137_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord)))))
    (fun (_v138_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v139_membershipTest :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v140_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v141_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v139_membershipTest) _v140_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v140_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v142_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v139_membershipTest) _v140_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v140_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v139_membershipTest) _v140_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v140_actualBit)))))))
    _v22_wordInClass) _v138_rewriteNatural)) (binaryMultiplicityTestMatchesFirstCountClass _v1_length _v2_selectedWord
    _v22_wordInClass) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (xmlSumRec% ((fun (_v145_equalityOutcome :
    (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))) →
    False) : Prop)))) => ((xmlSumElim% ((fun (_v146_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v147_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v145_equalityOutcome)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))))
    ((fun (_v143_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v22_wordInClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v2_selectedWord)))) => (@False.elim ((rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (_v96_differentNaturals _v143_equalNaturals)))) ((fun (_v144_differentNaturals :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (firstBinaryCountIndex _v1_length _v22_wordInClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (firstBinaryCountIndex _v1_length _v2_selectedWord))) →
    False) : Prop)) => rfl))))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_mul (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight
    _v4_secondWeight)))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length) (fun (_v156_membershipTest :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length))) =>
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v157_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v158_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v156_membershipTest) _v157_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v157_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v159_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v156_membershipTest) _v157_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v157_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v156_membershipTest) _v157_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v157_actualBit))))))))
    (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)) (scaleANaturalSumOnTheRight
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)
    (fun (_v160_membershipTest : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length)))
    => (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.scheduleProduct
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v161_actualBit :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    (xmlSumElim% ((fun (_v162_equalityReceipt : ((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v160_membershipTest) _v161_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v161_actualBit))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v163_inequalityReceipt : ((((countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v160_membershipTest) _v161_actualBit) = ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v161_actualBit)) →
    False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (countActualBinarySymbol _v1_length
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length
    _v160_membershipTest) _v161_actualBit) ((selectedBinaryMultiplicities _v1_length _v2_selectedWord) _v161_actualBit)))))))
    (massOfDecodedBinaryWord _v1_length _v2_selectedWord _v3_firstWeight _v4_secondWeight)))

def binaryMassCut (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_firstWeight :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_secondWeight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_first : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_second : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_lengthProof :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v4_first _v5_second) = _v1_length)) : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstWeight _v3_secondWeight) _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_firstWeight _v4_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_secondWeight _v5_second)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_count (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_firstWeight
    _v4_first)) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_secondWeight _v5_second)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstWeight
    _v3_secondWeight) _v1_length)))) :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstWeight _v3_secondWeight) _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_count
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_firstWeight _v4_first))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_secondWeight _v5_second))))

def binaryWordCountWitnessData (_v1_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_firstWeight :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_secondWeight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v4_positive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstWeight
    _v3_secondWeight))) (_v5_firstCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_secondCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v7_classCardinality : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v8_lengthAgrees : ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_firstCount _v6_secondCount) = _v1_length))
    (_v9_cardinalityAgrees : (_v7_classCardinality =
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length (twoSymbolMultiplicities _v5_firstCount _v6_secondCount))))
    (_v10_massAgrees : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstWeight _v3_secondWeight) _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v7_classCardinality
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_firstWeight _v5_firstCount))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_secondWeight _v6_secondCount))))) : (PSigma (fun (_v11_leftCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v12_rightCopies :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v13_classCardinality :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (And ((rdpc.MatrixMultiplicationExponent.FiniteData.add _v11_leftCopies
    _v12_rightCopies) = _v1_length) (And (_v13_classCardinality =
    (rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.countedWordSize
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_length (twoSymbolMultiplicities _v11_leftCopies
    _v12_rightCopies))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v2_firstWeight _v3_secondWeight) _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_length)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v13_classCardinality
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v2_firstWeight _v11_leftCopies))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_secondWeight _v12_rightCopies)))))))))))) :=
  (PSigma.mk _v5_firstCount (PSigma.mk _v6_secondCount (PSigma.mk _v7_classCardinality (And.intro _v8_lengthAgrees (And.intro _v9_cardinalityAgrees _v10_massAgrees)))))

def firstPositiveWordEntryData (_v1_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_nonnegativeValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_size))
    (_v3_sumPositive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_size
    _v2_nonnegativeValues))) : (PSigma (fun (_v4_contributingIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v2_nonnegativeValues _v4_contributingIndex)))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v6_nonnegativeValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v5_trialBound)), (∀
    (_v7_sumPositive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v5_trialBound
    _v6_nonnegativeValues))), (PSigma (fun (_v8_contributingIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v5_trialBound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v6_nonnegativeValues _v8_contributingIndex))))))) (fun
    (_v9_nonnegativeValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v10_sumPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v9_nonnegativeValues))) => (@False.elim (PSigma (fun
    (_v11_contributingIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (_v9_nonnegativeValues _v11_contributingIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v9_nonnegativeValues) (fun (_v12_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v12_rewriteNatural)) _v10_sumPositive
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_zero
    _v9_nonnegativeValues)))))) (fun (_v13_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v17_previousTrial : (∀ (_v14_nonnegativeValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_previousTrialBound)), (∀ (_v15_sumPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v13_previousTrialBound _v14_nonnegativeValues))), (PSigma (fun (_v16_contributingIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v14_nonnegativeValues _v16_contributingIndex))))))) => (fun
    (_v18_nonnegativeValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound))) => (fun (_v19_sumPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound) _v18_nonnegativeValues))) => (xmlSumElim%
    ((fun (_v20_firstZero : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v18_nonnegativeValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousTrialBound))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => ((fun (_v23_positiveTailWithEvidence : (PSigma (fun
    (_v21_positiveTail : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) ((fun (_v22_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)) => (_v18_nonnegativeValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound _v22_tailIndex))) _v21_positiveTail))))) =>
    (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound (PSigma.fst
    _v23_positiveTailWithEvidence)) (PSigma.snd _v23_positiveTailWithEvidence))) (_v17_previousTrial (fun (_v24_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)) => (_v18_nonnegativeValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound _v24_tailIndex))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound) _v18_nonnegativeValues) (fun
    (_v25_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v25_rewriteNatural)) _v19_sumPositive
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_previousTrialBound (fun (_v26_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)) => (_v18_nonnegativeValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound _v26_tailIndex)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v13_previousTrialBound (fun (_v27_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)) =>
    (_v18_nonnegativeValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound _v27_tailIndex)))))
    (fun (_v28_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v13_previousTrialBound) _v18_nonnegativeValues) _v28_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (_v18_nonnegativeValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_previousTrialBound (fun (_v29_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)) => (_v18_nonnegativeValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound _v29_tailIndex))))) (fun (_v30_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v13_previousTrialBound) _v18_nonnegativeValues) _v30_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ _v13_previousTrialBound _v18_nonnegativeValues)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_previousTrialBound (fun (_v31_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)) => (_v18_nonnegativeValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound _v31_tailIndex))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v18_nonnegativeValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousTrialBound)) (fun (_v32_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v18_nonnegativeValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_previousTrialBound (fun (_v33_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)) => (_v18_nonnegativeValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound _v33_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v32_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v13_previousTrialBound (fun (_v34_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)) =>
    (_v18_nonnegativeValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound _v34_tailIndex)))))))
    rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq
    (_v18_nonnegativeValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousTrialBound)) _v20_firstZero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_previousTrialBound (fun (_v35_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)) => (_v18_nonnegativeValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound _v35_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v13_previousTrialBound (fun (_v36_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_previousTrialBound)) =>
    (_v18_nonnegativeValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v13_previousTrialBound
    _v36_tailIndex))))))))))) ((fun (_v37_firstPositive : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (_v18_nonnegativeValues (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousTrialBound)))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousTrialBound) _v37_firstPositive)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare (_v18_nonnegativeValues
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v13_previousTrialBound))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) _v1_size) _v2_nonnegativeValues _v3_sumPositive)

theorem interchangeTwoNaturalSums (_v1_leftSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_rightSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_finiteTable : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_rightSize)
    _v1_leftSize)) : ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_leftSize (fun (_v4_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_leftSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v2_rightSize (_v3_finiteTable _v4_row)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_rightSize (fun
    (_v5_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_leftSize (fun (_v6_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_leftSize)) => (_v3_finiteTable _v6_rowInColumn _v5_column)))))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v8_rightSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀
    (_v9_finiteTable : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v8_rightSize) _v7_trialBound)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v7_trialBound (fun (_v10_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_trialBound)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v8_rightSize (_v9_finiteTable _v10_row)))) = (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v8_rightSize (fun
    (_v11_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v7_trialBound (fun (_v12_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v7_trialBound)) => (_v9_finiteTable _v12_rowInColumn _v11_column)))))))))
    (fun (_v13_rightSize : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_finiteTable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v13_rightSize) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v15_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v16_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_rightSize
    (_v14_finiteTable _v16_row)))) _v15_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_zero (fun (_v17_row
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_rightSize (_v14_finiteTable _v17_row))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_rightSize (fun (_v18_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v19_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v14_finiteTable
    _v19_rowInColumn _v18_column))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_rightSize (fun (_v20_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v21_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v14_finiteTable
    _v21_rowInColumn _v20_column))))) (fun (_v22_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v22_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v13_rightSize (fun (_v23_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v24_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (_v14_finiteTable _v24_rowInColumn _v23_column))))))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v13_rightSize
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v25_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_rightSize (fun (_v26_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v27_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v14_finiteTable
    _v27_rowInColumn _v26_column))))) _v25_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_rightSize (fun (_v28_allZero :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_rightSize)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (fun (_v29_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v13_rightSize (fun
    (_v30_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v31_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (_v14_finiteTable _v31_rowInColumn _v30_column))))) _v29_rewriteNatural)) (pointwiseCongruenceOfNaturalSums _v13_rightSize
    (fun (_v32_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v33_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    => (_v14_finiteTable _v33_rowInColumn _v32_column)))) (fun (_v34_allZero : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v13_rightSize)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v35_columnWithNoRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v13_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_zero (fun (_v36_noRows :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (_v14_finiteTable
    _v36_noRows _v35_columnWithNoRows))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v13_rightSize
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (sumOfARepeatedNatural _v13_rightSize
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_zero _v13_rightSize)))))) (fun (_v37_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v43_previousTrial : (∀ (_v38_rightSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v39_finiteTable : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v38_rightSize)
    _v37_previousTrialBound)), ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v37_previousTrialBound (fun (_v40_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v38_rightSize (_v39_finiteTable _v40_row)))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v38_rightSize (fun (_v41_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v38_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v37_previousTrialBound (fun (_v42_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound))
    => (_v39_finiteTable _v42_rowInColumn _v41_column))))))))) => (fun (_v44_rightSize :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v45_finiteTable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v44_rightSize) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v37_previousTrialBound))) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (fun (_v46_summandOfBothArrays :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((_v45_finiteTable (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v37_previousTrialBound)) _v46_summandOfBothArrays)
    ((fun (_v47_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v37_previousTrialBound (fun (_v48_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => ((fun (_v49_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v49_tailIndex))) _v48_rowInColumn
    _v47_column)))) _v46_summandOfBothArrays)))) (fun (_v50_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousTrialBound) (fun (_v51_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v37_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (_v45_finiteTable
    _v51_row)))) _v50_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize
    (_v45_finiteTable (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v37_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (fun (_v52_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v37_previousTrialBound (fun (_v53_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound))
    => ((fun (_v54_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v54_tailIndex))) _v53_rowInColumn
    _v52_column)))))) (fun (_v55_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousTrialBound) (fun (_v56_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v37_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (_v45_finiteTable
    _v56_row)))) _v55_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize
    (_v45_finiteTable (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v37_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v37_previousTrialBound (fun (_v57_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize ((fun (_v58_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v58_tailIndex))) _v57_row))))) (fun
    (_v59_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousTrialBound) (fun (_v60_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v37_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (_v45_finiteTable
    _v60_row)))) _v59_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ _v37_previousTrialBound (fun
    (_v61_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v37_previousTrialBound))) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (_v45_finiteTable
    _v61_row)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v44_rightSize (_v45_finiteTable (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v37_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (fun (_v62_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v37_previousTrialBound (fun (_v63_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound))
    => ((fun (_v64_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v64_tailIndex))) _v63_rowInColumn
    _v62_column)))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v37_previousTrialBound (fun (_v65_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize ((fun (_v66_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v66_tailIndex))) _v65_row)))) (fun
    (_v67_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v37_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v37_previousTrialBound (fun (_v68_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize ((fun (_v69_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v69_tailIndex))) _v68_row)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize
    (_v45_finiteTable (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v37_previousTrialBound))) _v67_rewriteNatural)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (fun (_v70_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v37_previousTrialBound (fun (_v71_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound))
    => ((fun (_v72_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v72_tailIndex))) _v71_rowInColumn
    _v70_column))))) (_v43_previousTrial _v44_rightSize (fun (_v73_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v37_previousTrialBound)) => (_v45_finiteTable (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound
    _v73_tailIndex)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (fun (_v74_summandOfBothArrays :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((_v45_finiteTable (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v37_previousTrialBound)) _v74_summandOfBothArrays)
    ((fun (_v75_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v37_previousTrialBound (fun (_v76_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => ((fun (_v77_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v77_tailIndex))) _v76_rowInColumn
    _v75_column)))) _v74_summandOfBothArrays)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (fun (_v78_summandOfBothArrays :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((_v45_finiteTable (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v37_previousTrialBound)) _v78_summandOfBothArrays)
    ((fun (_v79_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v37_previousTrialBound (fun (_v80_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => ((fun (_v81_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v81_tailIndex))) _v80_rowInColumn
    _v79_column)))) _v78_summandOfBothArrays)))) (fun (_v82_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v82_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v44_rightSize (fun (_v83_summandOfBothArrays : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.add ((_v45_finiteTable (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v37_previousTrialBound)) _v83_summandOfBothArrays) ((fun (_v84_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v37_previousTrialBound (fun (_v85_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => ((fun (_v86_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v86_tailIndex))) _v85_rowInColumn
    _v84_column)))) _v83_summandOfBothArrays)))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v37_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (fun (_v87_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v37_previousTrialBound (fun (_v88_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound))
    => ((fun (_v89_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v89_tailIndex))) _v88_rowInColumn
    _v87_column)))))) (additionUnderNaturalSum _v44_rightSize (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v37_previousTrialBound)) (fun (_v90_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v37_previousTrialBound (fun (_v91_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound))
    => ((fun (_v92_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v92_tailIndex))) _v91_rowInColumn
    _v90_column))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (fun (_v93_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousTrialBound) (fun (_v94_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v37_previousTrialBound))) => (_v45_finiteTable _v94_rowInColumn _v93_column))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (fun
    (_v95_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v37_previousTrialBound) (fun (_v96_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousTrialBound))) => (_v45_finiteTable _v96_rowInColumn
    _v95_column))))) (fun (_v97_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v97_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v44_rightSize (fun (_v98_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v37_previousTrialBound) (fun (_v99_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousTrialBound))) => (_v45_finiteTable _v99_rowInColumn
    _v98_column))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v44_rightSize (fun (_v100_summandOfBothArrays :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((_v45_finiteTable (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v37_previousTrialBound))
    _v100_summandOfBothArrays) ((fun (_v101_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v37_previousTrialBound (fun (_v102_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => ((fun (_v103_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v103_tailIndex))) _v102_rowInColumn
    _v101_column)))) _v100_summandOfBothArrays)))) (pointwiseCongruenceOfNaturalSums _v44_rightSize (fun (_v104_column :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v37_previousTrialBound) (fun (_v105_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v37_previousTrialBound))) => (_v45_finiteTable _v105_rowInColumn _v104_column)))) (fun (_v106_summandOfBothArrays :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add
    ((_v45_finiteTable (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v37_previousTrialBound))
    _v106_summandOfBothArrays) ((fun (_v107_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v44_rightSize)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v37_previousTrialBound (fun (_v108_rowInColumn :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => ((fun (_v109_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v37_previousTrialBound)) => (_v45_finiteTable
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v37_previousTrialBound _v109_tailIndex))) _v108_rowInColumn
    _v107_column)))) _v106_summandOfBothArrays))) (fun (_v110_columnToSplit : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v44_rightSize)) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ _v37_previousTrialBound (fun (_v111_rowInColumn
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v37_previousTrialBound))) => (_v45_finiteTable _v111_rowInColumn _v110_columnToSplit))))))))))) _v1_leftSize) _v2_rightSize
    _v3_finiteTable)

def maximizingWordClassData (_v1_oneLessThanNumberOfBins : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_allBins :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oneLessThanNumberOfBins))) : (PSigma (fun (_v3_maximizingIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_oneLessThanNumberOfBins))) => ((∀ (_v4_comparisonIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_oneLessThanNumberOfBins))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v2_allBins _v4_comparisonIndex) (_v2_allBins _v3_maximizingIndex))) :
    Prop))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v5_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v6_allBins : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_trialBound))),
    (PSigma (fun (_v7_maximizingIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_trialBound))) => ((∀ (_v8_comparisonIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_trialBound))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v6_allBins _v8_comparisonIndex) (_v6_allBins _v7_maximizingIndex))) :
    Prop))))) (fun (_v9_allBins : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v10_onlyIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (xmlSumElim% ((fun (_v11_zeroIndexEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    _v10_onlyIndex)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v12_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v9_allBins
    _v12_rewriteIndex) (_v9_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl
    (_v9_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    _v10_onlyIndex _v11_zeroIndexEquality))) ((fun (_v14_successorIndexEquality : (PSigma (fun (_v13_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v13_predecessorIndex) = _v10_onlyIndex)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v14_successorIndexEquality)) (fun (_v15_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v9_allBins _v15_rewriteIndex) (_v9_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v9_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v14_successorIndexEquality))) (_v9_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (PSigma.fst _v14_successorIndexEquality)) _v10_onlyIndex (PSigma.snd
    _v14_successorIndexEquality)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v10_onlyIndex)))))) (fun (_v16_previousTrialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v20_previousTrial : (∀ (_v17_allBins :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))), (PSigma (fun (_v18_maximizingIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) => ((∀ (_v19_comparisonIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v17_allBins _v19_comparisonIndex) (_v17_allBins _v18_maximizingIndex)))
    : Prop))))) => (fun (_v21_allBins : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))) => ((fun (_v26_largestTailBinWithEvidence :
    (PSigma (fun (_v22_largestTailBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))) => ((∀ (_v23_tailBin :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE ((fun (_v24_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) => (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound) _v24_tailIndex))) _v23_tailBin) ((fun
    (_v25_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) => (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound) _v25_tailIndex))) _v22_largestTailBin))) :
    Prop)))) => (xmlSumElim% ((fun (_v27_firstBinAtLeastTail : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) (PSigma.fst _v26_largestTailBinWithEvidence))) (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))))) => (PSigma.mk (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)) (fun (_v28_candidate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))) => (xmlSumElim% ((fun
    (_v29_zeroIndexEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)) = _v28_candidate)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound)) (fun (_v30_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v21_allBins _v30_rewriteIndex)
    (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_refl (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound)))) _v28_candidate _v29_zeroIndexEquality))) ((fun (_v32_successorIndexEquality : (PSigma (fun
    (_v31_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) _v31_predecessorIndex) = _v28_candidate)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) (PSigma.fst _v32_successorIndexEquality)) (fun (_v33_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v21_allBins _v33_rewriteIndex) (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) (PSigma.fst _v32_successorIndexEquality))) (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) (PSigma.fst _v26_largestTailBinWithEvidence))) (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) ((PSigma.snd _v26_largestTailBinWithEvidence) (PSigma.fst _v32_successorIndexEquality))
    _v27_firstBinAtLeastTail) _v28_candidate (PSigma.snd _v32_successorIndexEquality))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) _v28_candidate))))))) ((fun (_v34_firstBinSmaller :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLT (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))) (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) (PSigma.fst _v26_largestTailBinWithEvidence))))) => (PSigma.mk
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) (PSigma.fst _v26_largestTailBinWithEvidence)) (fun (_v35_candidate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))) => (xmlSumElim% ((fun
    (_v36_zeroIndexEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)) = _v35_candidate)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound)) (fun (_v37_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound)))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v21_allBins _v37_rewriteIndex)
    (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) (PSigma.fst _v26_largestTailBinWithEvidence)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound)))) (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound) (PSigma.fst _v26_largestTailBinWithEvidence)))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound)))) (fun (_v38_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))) _v38_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))) (fun (_v39_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v39_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddLeftMono rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v40_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))) _v40_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v41_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))) _v41_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_succ (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v21_allBins (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v42_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v42_rewriteNatural))) rfl (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))) (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))))))) _v34_firstBinSmaller) _v35_candidate _v36_zeroIndexEquality))) ((fun
    (_v44_successorIndexEquality : (PSigma (fun (_v43_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) _v43_predecessorIndex) = _v35_candidate)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) (PSigma.fst _v44_successorIndexEquality)) (fun (_v45_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v21_allBins _v45_rewriteIndex) (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) (PSigma.fst _v26_largestTailBinWithEvidence))))) ((PSigma.snd _v26_largestTailBinWithEvidence)
    (PSigma.fst _v44_successorIndexEquality)) _v35_candidate (PSigma.snd _v44_successorIndexEquality))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) _v35_candidate))))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) (PSigma.fst _v26_largestTailBinWithEvidence))) (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound))))))) (_v20_previousTrial (fun (_v46_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previousTrialBound))) => (_v21_allBins
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previousTrialBound) _v46_tailIndex)))))))) _v1_oneLessThanNumberOfBins) _v2_allBins)

theorem naturalSumBoundedByNumberOfEntries (_v1_sumLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_sumLength))
    (_v3_commonUpperBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_withinBound : ((∀ (_v4_point :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_sumLength)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (_v2_values _v4_point) _v3_commonUpperBound)) : Prop)) : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_sumLength _v2_values)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v1_sumLength _v3_commonUpperBound)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_trialBound)), (∀ (_v8_commonUpperBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v10_withinBound : ((∀ (_v9_point :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_trialBound)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (_v7_values _v9_point) _v8_commonUpperBound)) : Prop)), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_trialBound _v7_values)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v6_trialBound _v8_commonUpperBound)))))) (fun (_v11_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v12_commonUpperBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_withinBound : ((∀ (_v13_point :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v11_values _v13_point) _v12_commonUpperBound)) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun
    (_v15_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v15_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_commonUpperBound)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE.zeroLE (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_commonUpperBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v11_values)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v11_values) (fun (_v16_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v16_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v11_values))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_zero
    _v11_values)))))) (fun (_v17_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v22_previousTrial : (∀ (_v18_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v17_previousTrialBound)), (∀ (_v19_commonUpperBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), (∀ (_v21_withinBound : ((∀ (_v20_point :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v18_values _v20_point) _v19_commonUpperBound)) : Prop)),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v17_previousTrialBound _v18_values) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v17_previousTrialBound
    _v19_commonUpperBound)))))) => (fun (_v23_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound))) => (fun (_v24_commonUpperBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v26_withinBound : ((∀ (_v25_point : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound))),
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (_v23_values _v25_point) _v24_commonUpperBound)) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v23_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v27_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v23_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v27_tailIndex))))) (fun (_v28_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v28_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound) _v24_commonUpperBound))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v24_commonUpperBound (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v17_previousTrialBound _v24_commonUpperBound)) (fun (_v29_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v23_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v30_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v23_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v30_tailIndex))))) _v29_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natAddMono (_v23_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v17_previousTrialBound)) _v24_commonUpperBound (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound
    (fun (_v31_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v23_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v31_tailIndex))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v17_previousTrialBound _v24_commonUpperBound) (_v26_withinBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound)) (_v22_previousTrial (fun (_v32_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v23_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v32_tailIndex))) _v24_commonUpperBound (fun
    (_v33_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v26_withinBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v33_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound) _v24_commonUpperBound) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v17_previousTrialBound
    _v24_commonUpperBound) _v24_commonUpperBound) (fun (_v34_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add _v24_commonUpperBound
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v17_previousTrialBound _v24_commonUpperBound)) _v34_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm _v24_commonUpperBound (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v17_previousTrialBound _v24_commonUpperBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) _v24_commonUpperBound) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) _v24_commonUpperBound) (fun
    (_v35_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v35_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) _v24_commonUpperBound))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v17_previousTrialBound
    _v24_commonUpperBound) _v24_commonUpperBound) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_mul _v17_previousTrialBound
    _v24_commonUpperBound)))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) _v23_values) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_previousTrialBound) _v23_values) (fun (_v36_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v36_rewriteNatural
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v17_previousTrialBound) _v23_values))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v23_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v17_previousTrialBound (fun (_v37_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_previousTrialBound)) => (_v23_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_previousTrialBound _v37_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ _v17_previousTrialBound _v23_values)))))))) _v1_sumLength)
    _v2_values _v3_commonUpperBound _v5_withinBound)

theorem oneTermOfNaturalSum (_v1_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_exactlyOneBin :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)) (_v3_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_size)) (_v5_otherBinsZero : ((∀ (_v4_otherBin :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_size)), (((((_v4_otherBin = _v2_exactlyOneBin) → False) : Prop) →
    ((_v3_values _v4_otherBin) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v1_size _v3_values) = (_v3_values _v2_exactlyOneBin)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_trialBound :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_exactlyOneBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v6_trialBound)), (∀ (_v8_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v6_trialBound)), (∀ (_v10_otherBinsZero : ((∀ (_v9_otherBin :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_trialBound)), (((((_v9_otherBin = _v7_exactlyOneBin) → False) : Prop) →
    ((_v8_values _v9_otherBin) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v6_trialBound _v8_values) = (_v8_values _v7_exactlyOneBin)))))) (fun
    (_v11_exactlyOneBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v12_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v14_otherBinsZero : ((∀ (_v13_otherBin :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (((((_v13_otherBin
    = _v11_exactlyOneBin) → False) : Prop) → ((_v12_values _v13_otherBin) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v12_values) = (_v12_values _v11_exactlyOneBin)) _v11_exactlyOneBin))))
    (fun (_v15_previousTrialBound : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v20_previousTrial : (∀
    (_v16_exactlyOneBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)), (∀ (_v17_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v15_previousTrialBound)), (∀ (_v19_otherBinsZero : ((∀ (_v18_otherBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v15_previousTrialBound)), (((((_v18_otherBin = _v16_exactlyOneBin) → False) : Prop) → ((_v17_values _v18_otherBin) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)),
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previousTrialBound _v17_values) = (_v17_values
    _v16_exactlyOneBin)))))) => (fun (_v21_exactlyOneBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previousTrialBound))) => (fun (_v22_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previousTrialBound))) => (fun (_v24_otherBinsZero : ((∀
    (_v23_otherBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound))), (((((_v23_otherBin = _v21_exactlyOneBin) → False) : Prop) → ((_v22_values _v23_otherBin) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) => ((xmlSumElim% ((fun (_v25_zeroIndexEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previousTrialBound) = _v21_exactlyOneBin)) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previousTrialBound) (fun
    (_v26_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound))) => ((((∀ (_v27_otherBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previousTrialBound))), (((((_v27_otherBin = _v26_rewriteIndex) →
    False) : Prop) → ((_v22_values _v27_otherBin) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound) _v22_values) = (_v22_values _v26_rewriteIndex))) : Prop)) (fun (_v29_otherRowsZero : ((∀
    (_v28_otherBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound))), (((((_v28_otherBin = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previousTrialBound)) → False) : Prop) → ((_v22_values _v28_otherBin) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previousTrialBound))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v30_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound) _v22_values) _v30_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previousTrialBound (fun (_v31_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v31_tailIndex))))) (fun (_v32_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound) _v22_values) _v32_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ
    _v15_previousTrialBound _v22_values) (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previousTrialBound))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previousTrialBound (fun (_v33_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v33_tailIndex)))) (fun (_v34_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previousTrialBound (fun (_v35_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v35_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previousTrialBound)) _v34_rewriteNatural))) rfl rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v36_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previousTrialBound (fun (_v37_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v37_tailIndex)))) _v36_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v15_previousTrialBound (fun (_v38_allZero : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun (_v39_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previousTrialBound (fun (_v40_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v40_tailIndex)))) _v39_rewriteNatural))
    (pointwiseCongruenceOfNaturalSums _v15_previousTrialBound (fun (_v41_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v41_tailIndex))) (fun (_v42_allZero :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v43_zeroTailSummand :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v29_otherRowsZero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v43_zeroTailSummand) (fun (_v44_cannotBeHead
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v43_zeroTailSummand) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previousTrialBound))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v15_previousTrialBound _v43_zeroTailSummand (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound
    _v43_zeroTailSummand) (fun (_v45_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previousTrialBound))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound)) _v45_rewriteIndex (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound
    _v43_zeroTailSummand))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previousTrialBound)
    _v44_cannotBeHead)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v15_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (sumOfARepeatedNatural _v15_previousTrialBound
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_zero _v15_previousTrialBound)))) (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_zero (_v22_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previousTrialBound))))) _v21_exactlyOneBin _v25_zeroIndexEquality))) ((fun (_v47_successorIndexEquality : (PSigma (fun
    (_v46_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v46_predecessorIndex) =
    _v21_exactlyOneBin)))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound (PSigma.fst _v47_successorIndexEquality)) (fun
    (_v48_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound))) => ((((∀ (_v49_otherBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previousTrialBound))), (((((_v49_otherBin = _v48_rewriteIndex) →
    False) : Prop) → ((_v22_values _v49_otherBin) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound) _v22_values) = (_v22_values _v48_rewriteIndex))) : Prop)) (fun (_v51_otherRowsZero : ((∀
    (_v50_otherBin : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound))), (((((_v50_otherBin = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    _v15_previousTrialBound (PSigma.fst _v47_successorIndexEquality))) → False) : Prop) → ((_v22_values _v50_otherBin) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((fun (_v52_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v52_tailIndex))) (PSigma.fst
    _v47_successorIndexEquality))) (fun (_v53_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_previousTrialBound) _v22_values) _v53_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previousTrialBound))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previousTrialBound (fun (_v54_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v54_tailIndex))))) (fun (_v55_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v15_previousTrialBound) _v22_values) _v55_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ
    _v15_previousTrialBound _v22_values) (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero ((fun (_v56_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v56_tailIndex))) (PSigma.fst
    _v47_successorIndexEquality))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previousTrialBound (fun (_v57_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v57_tailIndex))))) (fun (_v58_rewriteNatural
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previousTrialBound (fun (_v59_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v59_tailIndex))))) _v58_rewriteNatural))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previousTrialBound)) (fun (_v60_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v22_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v15_previousTrialBound)) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previousTrialBound (fun (_v61_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v61_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v60_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    _v15_previousTrialBound (fun (_v62_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) =>
    (_v22_values (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v62_tailIndex))))))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v51_otherRowsZero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previousTrialBound) (fun (_v63_headDiffers :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_previousTrialBound) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound (PSigma.fst _v47_successorIndexEquality)))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v15_previousTrialBound (PSigma.fst _v47_successorIndexEquality)
    _v63_headDiffers)))) (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    ((fun (_v64_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v64_tailIndex))) (PSigma.fst
    _v47_successorIndexEquality))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previousTrialBound (fun (_v65_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v65_tailIndex)))) (fun (_v66_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v15_previousTrialBound (fun (_v67_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v67_tailIndex)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v66_rewriteNatural)))
    rfl ((fun (_v68_tailIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v68_tailIndex))) (PSigma.fst
    _v47_successorIndexEquality)) (_v20_previousTrial (PSigma.fst _v47_successorIndexEquality) (fun (_v69_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v69_tailIndex))) (fun (_v70_otherTailBin :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (fun (_v71_notMatchingIndex :
    (((_v70_otherTailBin = (PSigma.fst _v47_successorIndexEquality)) → False) : Prop)) => (_v51_otherRowsZero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v70_otherTailBin) (fun
    (_v72_successorEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v70_otherTailBin)
    = (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound (PSigma.fst _v47_successorIndexEquality))))
    => (_v71_notMatchingIndex (rdpc.MatrixMultiplicationExponent.FiniteData.finSucc_injective _v15_previousTrialBound
    _v70_otherTailBin (PSigma.fst _v47_successorIndexEquality) _v72_successorEquality)))))))))) (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound (PSigma.fst _v47_successorIndexEquality)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add ((fun (_v73_tailIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_previousTrialBound)) => (_v22_values
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_previousTrialBound _v73_tailIndex))) (PSigma.fst
    _v47_successorIndexEquality))))) _v21_exactlyOneBin (PSigma.snd _v47_successorIndexEquality))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v15_previousTrialBound _v21_exactlyOneBin)))
    _v24_otherBinsZero)))))) _v1_size) _v2_exactlyOneBin _v3_values _v5_otherBinsZero)

def positiveWordInMaximalClassData (_v1_lastBinOrdinal : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_entryCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_classOfEachEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))
    _v2_entryCount)) (_v4_massOfEachEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v2_entryCount)) (_v5_positiveTotal :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount
    _v4_massOfEachEntry))) : (PSigma (fun (_v6_selectedEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_entryCount))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount
    _v4_massOfEachEntry) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (actualFiniteWeightedClassMass _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry
    (_v3_classOfEachEntry _v6_selectedEntry)))))) :=
  ((fun (_v13_maximizingClassWithEvidence : (PSigma (fun (_v7_maximizingClass : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => ((∀ (_v8_otherClass :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal))), (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE ((fun (_v9_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v10_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v10_class))
    _v9_row))) _v8_otherClass) ((fun (_v11_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v12_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v12_class))
    _v11_row))) _v7_maximizingClass))) : Prop)))) => (xmlSumElim% ((fun (_v16_classMassZero :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE ((fun (_v14_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v15_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v15_class))
    _v14_row))) (PSigma.fst _v13_maximizingClassWithEvidence)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (@False.elim (PSigma (fun (_v17_selectedEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_entryCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount
    _v4_massOfEachEntry) (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (actualFiniteWeightedClassMass _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry
    (_v3_classOfEachEntry _v17_selectedEntry)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)
    ((fun (_v18_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal))) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v19_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v19_class))
    _v18_row))) (PSigma.fst _v13_maximizingClassWithEvidence))) (fun (_v20_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v20_rewriteNatural)) (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_trans
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount _v4_massOfEachEntry)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)
    ((fun (_v21_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal))) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v22_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v22_class))
    _v21_row))) (PSigma.fst _v13_maximizingClassWithEvidence))) _v5_positiveTotal (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (fun (_v23_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v24_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v24_class))
    _v23_row)))) (fun (_v25_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v25_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) ((fun (_v26_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v27_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v27_class))
    _v26_row))) (PSigma.fst _v13_maximizingClassWithEvidence))))) (naturalSumBoundedByNumberOfEntries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (fun (_v28_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v29_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v29_class))
    _v28_row))) ((fun (_v30_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v31_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v31_class))
    _v30_row))) (PSigma.fst _v13_maximizingClassWithEvidence)) (PSigma.snd _v13_maximizingClassWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount _v4_massOfEachEntry) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount (fun
    (_v32_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_entryCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (fun (_v33_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => ((fun (_v34_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v34_class))
    _v33_rowInColumn _v32_column))))) (fun (_v35_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (fun (_v36_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v37_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v37_class))
    _v36_row)))) _v35_rewriteNatural)) (interchangeTwoNaturalSums (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v2_entryCount (fun (_v38_class : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (actualFiniteWeightedClassEntries
    _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v38_class)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount _v4_massOfEachEntry) (pointwiseCongruenceOfNaturalSums
    _v2_entryCount (fun (_v39_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_entryCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (fun (_v40_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => ((fun (_v41_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v41_class))
    _v40_rowInColumn _v39_column)))) _v4_massOfEachEntry (fun (_v42_eachEntryContributesToOneClass :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_entryCount)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v43_candidate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (xmlSumElim% ((fun (_v44_selectedIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v43_candidate))) => ((fun (_v45_massOfFixedEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (_v4_massOfEachEntry
    _v42_eachEntryContributesToOneClass)) _v43_candidate))) ((fun (_v46_unselectedIndex :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v43_candidate)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v43_candidate))))) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)) (fun (_v47_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (fun (_v48_candidate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (xmlSumElim% ((fun (_v49_selectedIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v48_candidate))) => ((fun (_v50_massOfFixedEntry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (_v4_massOfEachEntry _v42_eachEntryContributesToOneClass)) _v48_candidate))) ((fun (_v51_unselectedIndex :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v48_candidate)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v48_candidate)))))) _v47_rewriteNatural))
    (oneTermOfNaturalSum (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass) (fun (_v52_candidate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (xmlSumElim% ((fun (_v53_selectedIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v52_candidate))) => ((fun (_v54_massOfFixedEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (_v4_massOfEachEntry
    _v42_eachEntryContributesToOneClass)) _v52_candidate))) ((fun (_v55_unselectedIndex :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v52_candidate)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v52_candidate))))) (fun
    (_v56_candidateOffTheChosenIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (fun (_v57_distinct :
    (((_v56_candidateOffTheChosenIndex = (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) → False) : Prop)) =>
    (xmlSumRec% ((fun (_v64_equalityOutcome : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v56_candidateOffTheChosenIndex)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v56_candidateOffTheChosenIndex)) → False) : Prop)))) => ((xmlSumElim% ((fun (_v65_selectedIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v56_candidateOffTheChosenIndex))) => ((fun (_v66_massOfFixedEntry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (_v4_massOfEachEntry _v42_eachEntryContributesToOneClass)) _v56_candidateOffTheChosenIndex))) ((fun (_v67_unselectedIndex :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v56_candidateOffTheChosenIndex)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v64_equalityOutcome)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v56_candidateOffTheChosenIndex))) ((fun (_v58_equalNaturals :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v56_candidateOffTheChosenIndex))) => (@False.elim (((fun (_v59_massOfFixedEntry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (_v4_massOfEachEntry _v42_eachEntryContributesToOneClass)) _v56_candidateOffTheChosenIndex) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) ((fun (_v60_equalFiniteValues :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v56_candidateOffTheChosenIndex))) => ((fun (_v61_reverseEquality : ((_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass) = _v56_candidateOffTheChosenIndex)) => (_v57_distinct (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))
    (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass) (fun (_v62_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal)) _v62_rewriteIndex (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass))) rfl
    _v56_candidateOffTheChosenIndex _v61_reverseEquality))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass) _v56_candidateOffTheChosenIndex _v60_equalFiniteValues))) _v58_equalNaturals)))) ((fun
    (_v63_differentNaturals : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v56_candidateOffTheChosenIndex)) → False) : Prop))
    => rfl)))))) ((fun (_v68_massOfFixedEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (_v4_massOfEachEntry
    _v42_eachEntryContributesToOneClass)) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) (xmlSumRec% ((fun
    (_v73_equalityOutcome : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass))) → False) : Prop)))) => ((xmlSumElim% ((fun (_v74_selectedIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)))) => ((fun (_v75_massOfFixedEntry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (_v4_massOfEachEntry _v42_eachEntryContributesToOneClass)) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass))))
    ((fun (_v76_unselectedIndex : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v73_equalityOutcome)) = ((fun (_v77_massOfFixedEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (_v4_massOfEachEntry
    _v42_eachEntryContributesToOneClass)) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)))) ((fun (_v69_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass)))) => rfl)) ((fun (_v70_differentNaturals :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass))) → False) : Prop)) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = ((fun (_v71_massOfFixedEntry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (_v4_massOfEachEntry _v42_eachEntryContributesToOneClass)) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)))
    (_v70_differentNaturals (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)) (_v3_classOfEachEntry
    _v42_eachEntryContributesToOneClass) (fun (_v72_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v72_rewriteIndex))) rfl (_v3_classOfEachEntry _v42_eachEntryContributesToOneClass) rfl))))))))))))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v78_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)
    ((fun (_v79_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal))) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v80_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v80_class))
    _v79_row))) (PSigma.fst _v13_maximizingClassWithEvidence))) _v78_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v81_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v82_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v82_class))
    _v81_row))) (PSigma.fst _v13_maximizingClassWithEvidence)) (fun (_v83_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)
    ((fun (_v84_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal))) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v85_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v85_class))
    _v84_row))) (PSigma.fst _v13_maximizingClassWithEvidence))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v83_rewriteNatural))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.natLE_zero_eq ((fun
    (_v86_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal))) => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v87_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v87_class))
    _v86_row))) (PSigma.fst _v13_maximizingClassWithEvidence)) _v16_classMassZero))
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (rdpc.MatrixMultiplicationExponent.FiniteData.mul_zero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))))))) ((fun (_v90_classMassPositive :
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) ((fun (_v88_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v89_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v89_class))
    _v88_row))) (PSigma.fst _v13_maximizingClassWithEvidence)))) => ((fun (_v93_positiveMemberEntryWithEvidence : (PSigma (fun
    (_v91_positiveMemberEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_entryCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) ((fun (_v92_class : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (actualFiniteWeightedClassEntries
    _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v92_class)) (PSigma.fst
    _v13_maximizingClassWithEvidence) _v91_positiveMemberEntry))))) => (PSigma.mk (PSigma.fst
    _v93_positiveMemberEntryWithEvidence) (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)) (PSigma.fst _v13_maximizingClassWithEvidence) (fun
    (_v94_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal))) => (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount _v4_massOfEachEntry)
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)
    (actualFiniteWeightedClassMass _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry
    _v94_rewriteIndex)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (fun (_v95_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v96_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v96_class))
    _v95_row)))) (fun (_v97_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE _v97_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) ((fun (_v98_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v99_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v99_class))
    _v98_row))) (PSigma.fst _v13_maximizingClassWithEvidence))))) (naturalSumBoundedByNumberOfEntries
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (fun (_v100_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v101_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v101_class))
    _v100_row))) ((fun (_v102_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v103_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v103_class))
    _v102_row))) (PSigma.fst _v13_maximizingClassWithEvidence)) (PSigma.snd _v13_maximizingClassWithEvidence))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount _v4_massOfEachEntry) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount (fun
    (_v104_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_entryCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (fun (_v105_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => ((fun (_v106_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v106_class))
    _v105_rowInColumn _v104_column))))) (fun (_v107_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (fun (_v108_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v109_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v109_class))
    _v108_row)))) _v107_rewriteNatural)) (interchangeTwoNaturalSums (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v2_entryCount (fun (_v110_class : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (actualFiniteWeightedClassEntries
    _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v110_class)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount _v4_massOfEachEntry) (pointwiseCongruenceOfNaturalSums
    _v2_entryCount (fun (_v111_column : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_entryCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (fun (_v112_rowInColumn : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => ((fun (_v113_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v113_class))
    _v112_rowInColumn _v111_column)))) _v4_massOfEachEntry (fun (_v114_eachEntryContributesToOneClass :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v2_entryCount)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((fun (_v115_candidate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (xmlSumElim% ((fun (_v116_selectedIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v115_candidate))) => ((fun (_v117_massOfFixedEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (_v4_massOfEachEntry
    _v114_eachEntryContributesToOneClass)) _v115_candidate))) ((fun (_v118_unselectedIndex :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v115_candidate)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v115_candidate))))) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) (fun (_v119_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (fun (_v120_candidate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (xmlSumElim% ((fun (_v121_selectedIndex : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v120_candidate))) => ((fun (_v122_massOfFixedEntry
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal))) => (_v4_massOfEachEntry _v114_eachEntryContributesToOneClass)) _v120_candidate))) ((fun
    (_v123_unselectedIndex : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v120_candidate)) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v120_candidate)))))) _v119_rewriteNatural)) (oneTermOfNaturalSum
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass) (fun (_v124_candidate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (xmlSumElim% ((fun (_v125_selectedIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v124_candidate))) => ((fun (_v126_massOfFixedEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (_v4_massOfEachEntry
    _v114_eachEntryContributesToOneClass)) _v124_candidate))) ((fun (_v127_unselectedIndex :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v124_candidate)) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v124_candidate))))) (fun
    (_v128_candidateOffTheChosenIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (fun (_v129_distinct :
    (((_v128_candidateOffTheChosenIndex = (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) → False) : Prop)) =>
    (xmlSumRec% ((fun (_v136_equalityOutcome : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v128_candidateOffTheChosenIndex)))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v128_candidateOffTheChosenIndex)) → False) : Prop)))) => ((xmlSumElim% ((fun (_v137_selectedIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v128_candidateOffTheChosenIndex))) => ((fun (_v138_massOfFixedEntry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (_v4_massOfEachEntry _v114_eachEntryContributesToOneClass)) _v128_candidateOffTheChosenIndex))) ((fun
    (_v139_unselectedIndex : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v128_candidateOffTheChosenIndex)) → False) :
    Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v136_equalityOutcome)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v128_candidateOffTheChosenIndex))) ((fun (_v130_equalNaturals :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v128_candidateOffTheChosenIndex))) => (@False.elim (((fun (_v131_massOfFixedEntry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (_v4_massOfEachEntry _v114_eachEntryContributesToOneClass)) _v128_candidateOffTheChosenIndex) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) ((fun (_v132_equalFiniteValues :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v128_candidateOffTheChosenIndex))) => ((fun (_v133_reverseEquality : ((_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass) = _v128_candidateOffTheChosenIndex)) => (_v129_distinct (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))
    (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass) (fun (_v134_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal)) _v134_rewriteIndex (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass))) rfl
    _v128_candidateOffTheChosenIndex _v133_reverseEquality))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass) _v128_candidateOffTheChosenIndex _v132_equalFiniteValues))) _v130_equalNaturals))))
    ((fun (_v135_differentNaturals : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) _v128_candidateOffTheChosenIndex)) → False) :
    Prop)) => rfl)))))) ((fun (_v140_massOfFixedEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (_v4_massOfEachEntry
    _v114_eachEntryContributesToOneClass)) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) (xmlSumRec% ((fun
    (_v145_equalityOutcome : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)))) (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass))) → False) : Prop)))) => ((xmlSumElim% ((fun (_v146_selectedIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)))) => ((fun (_v147_massOfFixedEntry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (_v4_massOfEachEntry _v114_eachEntryContributesToOneClass)) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass))))
    ((fun (_v148_unselectedIndex : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass))) → False) : Prop)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (_v145_equalityOutcome)) = ((fun (_v149_massOfFixedEntry : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) => (_v4_massOfEachEntry
    _v114_eachEntryContributesToOneClass)) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)))) ((fun (_v141_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass)))) => rfl)) ((fun (_v142_differentNaturals :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass))) → False) : Prop)) => (@False.elim
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero = ((fun (_v143_massOfFixedEntry :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (_v4_massOfEachEntry _v114_eachEntryContributesToOneClass)) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)))
    (_v142_differentNaturals (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)) (_v3_classOfEachEntry
    _v114_eachEntryContributesToOneClass) (fun (_v144_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) _v144_rewriteIndex))) rfl (_v3_classOfEachEntry _v114_eachEntryContributesToOneClass) rfl)))))))))))
    (_v3_classOfEachEntry (PSigma.fst _v93_positiveMemberEntryWithEvidence)) (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))
    (_v3_classOfEachEntry (PSigma.fst _v93_positiveMemberEntryWithEvidence)) (fun (_v150_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (@Eq (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal)) _v150_rewriteIndex (_v3_classOfEachEntry (PSigma.fst _v93_positiveMemberEntryWithEvidence)))) rfl
    (PSigma.fst _v13_maximizingClassWithEvidence) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry (PSigma.fst
    _v93_positiveMemberEntryWithEvidence)) (PSigma.fst _v13_maximizingClassWithEvidence) ((xmlSumRec% ((fun (_v155_equalityOutcome
    : (xmlCoproduct% (((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry (PSigma.fst
    _v93_positiveMemberEntryWithEvidence))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (PSigma.fst _v13_maximizingClassWithEvidence))))
    (((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry (PSigma.fst _v93_positiveMemberEntryWithEvidence))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (PSigma.fst _v13_maximizingClassWithEvidence))) → False) : Prop)))) =>
    (((rdpc.MatrixMultiplicationExponent.FiniteData.NatLE (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (xmlSumElim% ((fun (_v156_selectedIndex :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry (PSigma.fst _v93_positiveMemberEntryWithEvidence))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (PSigma.fst _v13_maximizingClassWithEvidence)))) => (_v4_massOfEachEntry (PSigma.fst
    _v93_positiveMemberEntryWithEvidence)))) ((fun (_v157_unselectedIndex :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry (PSigma.fst _v93_positiveMemberEntryWithEvidence))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (PSigma.fst _v13_maximizingClassWithEvidence))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (_v155_equalityOutcome))) →
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry (PSigma.fst _v93_positiveMemberEntryWithEvidence))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (PSigma.fst _v13_maximizingClassWithEvidence)))) : Prop)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry (PSigma.fst
    _v93_positiveMemberEntryWithEvidence))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (PSigma.fst _v13_maximizingClassWithEvidence))))
    ((fun (_v151_equalNaturals : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry (PSigma.fst
    _v93_positiveMemberEntryWithEvidence))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (PSigma.fst _v13_maximizingClassWithEvidence)))) =>
    (fun (_v152_positiveMemberWeight : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (_v4_massOfEachEntry (PSigma.fst _v93_positiveMemberEntryWithEvidence)))) => _v151_equalNaturals))) ((fun
    (_v153_differentNaturals : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (_v3_classOfEachEntry (PSigma.fst
    _v93_positiveMemberEntryWithEvidence))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal) (PSigma.fst _v13_maximizingClassWithEvidence))) →
    False) : Prop)) => (fun (_v154_positiveZero : (rdpc.MatrixMultiplicationExponent.FiniteData.NatLE
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@False.elim
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (_v3_classOfEachEntry (PSigma.fst _v93_positiveMemberEntryWithEvidence))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_lastBinOrdinal) (PSigma.fst _v13_maximizingClassWithEvidence)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.nat_strict_self_order_impossible
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v154_positiveZero)))))) (PSigma.snd
    _v93_positiveMemberEntryWithEvidence))))))) (firstPositiveWordEntryData _v2_entryCount ((fun (_v158_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v158_class))
    (PSigma.fst _v13_maximizingClassWithEvidence)) _v90_classMassPositive))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.powerWindowCompare ((fun (_v159_row :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v160_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v160_class))
    _v159_row))) (PSigma.fst _v13_maximizingClassWithEvidence)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (maximizingWordClassData _v1_lastBinOrdinal (fun (_v161_row : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat _v2_entryCount ((fun (_v162_class :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_lastBinOrdinal)))
    => (actualFiniteWeightedClassEntries _v1_lastBinOrdinal _v2_entryCount _v3_classOfEachEntry _v4_massOfEachEntry _v162_class))
    _v161_row)))))

theorem binaryWordWeightSplitsAtItsFirstSymbol (_v1_shorterLength : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v2_suffixCode : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength))) (_v3_firstWeight :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_secondWeight : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v5_firstSymbol : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) :
    ((massOfDecodedBinaryWord (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v6_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v7_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v6_position)) => _v5_firstSymbol)) ((fun (_v9_haveTail : (PSigma (fun (_v8_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v8_previous) = _v6_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v9_haveTail)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView
    _v1_shorterLength _v6_position))))) _v3_firstWeight _v4_secondWeight) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (massOfDecodedBinaryWord _v1_shorterLength _v2_suffixCode _v3_firstWeight _v4_secondWeight) (xmlSumElim% ((fun (_v10_firstBit
    : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v5_firstSymbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v3_firstWeight)) ((fun (_v11_otherBit :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v5_firstSymbol) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => _v4_secondWeight))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v5_firstSymbol)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) :=
  (xmlSumElim% ((fun (_v12_zeroIndexEquality : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =
    _v5_firstSymbol)) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v13_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((massOfDecodedBinaryWord (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v14_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v15_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v14_position)) => _v13_rewriteIndex)) ((fun (_v17_haveTail : (PSigma (fun (_v16_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v16_previous) = _v14_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v17_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v14_position))))) _v3_firstWeight
    _v4_secondWeight) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul (massOfDecodedBinaryWord _v1_shorterLength
    _v2_suffixCode _v3_firstWeight _v4_secondWeight) (xmlSumElim% ((fun (_v18_firstBit :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_rewriteIndex) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v3_firstWeight)) ((fun (_v19_otherBit :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v13_rewriteIndex) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => _v4_secondWeight))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v13_rewriteIndex)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_firstWeight) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v20_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v21_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v22_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v21_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v24_haveTail : (PSigma (fun (_v23_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v23_previous) = _v21_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v24_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v21_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v25_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v26_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v25_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v28_haveTail : (PSigma (fun (_v27_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v27_previous) = _v25_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v28_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v25_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v20_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_firstWeight) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_secondWeight (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v29_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v30_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v29_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v32_haveTail : (PSigma (fun (_v31_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v31_previous) = _v29_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v32_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v29_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v33_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v34_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v35_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v34_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v37_haveTail : (PSigma (fun (_v36_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v36_previous) = _v34_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v37_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v34_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v38_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v39_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v38_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v41_haveTail : (PSigma (fun (_v40_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v40_previous) = _v38_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v41_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v38_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v33_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v42_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v43_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v42_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v45_haveTail : (PSigma (fun (_v44_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v44_previous) = _v42_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v45_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v42_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v46_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v47_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v48_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v47_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v50_haveTail : (PSigma (fun (_v49_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v49_previous) = _v47_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v50_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v47_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v51_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v52_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v51_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v54_haveTail : (PSigma (fun (_v53_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v53_previous) = _v51_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v54_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v51_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v46_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v55_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v56_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v55_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v58_haveTail : (PSigma (fun (_v57_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v57_previous) = _v55_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v58_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v55_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_firstWeight) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_firstWeight (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v59_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v60_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v61_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v60_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v63_haveTail : (PSigma (fun (_v62_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v62_previous) = _v60_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v63_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v60_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v59_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v64_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v65_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v64_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v67_haveTail : (PSigma (fun (_v66_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v66_previous) = _v64_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v67_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v64_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v68_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v69_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v70_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v69_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v72_haveTail : (PSigma (fun (_v71_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v71_previous) = _v69_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v72_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v69_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    _v68_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v73_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v74_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v75_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v74_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v77_haveTail : (PSigma (fun (_v76_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v76_previous) = _v74_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v77_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v74_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v73_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v78_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v79_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v80_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v79_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v82_haveTail : (PSigma (fun (_v81_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v81_previous) = _v79_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v82_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v79_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v78_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v83_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v88_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v84_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v85_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v84_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v87_haveTail : (PSigma (fun (_v86_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v86_previous) = _v84_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v87_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v84_position)))) _v83_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v93_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v89_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v90_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v89_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v92_haveTail : (PSigma (fun (_v91_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v91_previous) = _v89_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v92_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v89_position)))) _v83_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v94_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v95_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v94_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v97_haveTail : (PSigma (fun (_v96_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v96_previous) = _v94_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v97_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v94_position)))) _v83_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (fun (_v98_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (fun (_v99_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v104_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v100_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v101_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v100_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v103_haveTail : (PSigma (fun (_v102_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v102_previous) = _v100_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v103_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v100_position)))))) _v99_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v109_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v105_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v106_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v105_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v108_haveTail : (PSigma (fun (_v107_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v107_previous) = _v105_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v108_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v105_position)))))) _v99_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v110_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v111_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v110_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v113_haveTail : (PSigma (fun (_v112_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v112_previous) = _v110_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v113_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v110_position)))))) _v99_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v98_rewriteNatural)) (pointwiseCongruenceOfNaturalSums
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v114_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v119_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v115_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v116_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v115_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v118_haveTail : (PSigma (fun (_v117_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v117_previous) = _v115_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v118_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v115_position)))))) _v114_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v124_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v120_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v121_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v120_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v123_haveTail : (PSigma (fun (_v122_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v122_previous) = _v120_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v123_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v120_position)))))) _v114_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v125_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v126_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v125_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v128_haveTail : (PSigma (fun (_v127_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v127_previous) = _v125_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v128_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v125_position)))))) _v114_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v129_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v134_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v130_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v131_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v130_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v133_haveTail : (PSigma (fun (_v132_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v132_previous) = _v130_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v133_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v130_position)))) _v129_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v139_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v135_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v136_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v135_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v138_haveTail : (PSigma (fun (_v137_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v137_previous) = _v135_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v138_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v135_position)))) _v129_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v140_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v141_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v140_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v143_haveTail : (PSigma (fun (_v142_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v142_previous) = _v140_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v143_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v140_position)))) _v129_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v144_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v145_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v146_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v145_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v148_haveTail : (PSigma (fun (_v147_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v147_previous) = _v145_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v148_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v145_position)))))) _v144_position) (fun
    (_v149_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((xmlSumElim% ((fun (_v154_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v150_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v151_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v150_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v153_haveTail : (PSigma (fun (_v152_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v152_previous) = _v150_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v153_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v150_position)))))) _v144_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v159_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v155_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v156_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v155_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v158_haveTail : (PSigma (fun (_v157_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v157_previous) = _v155_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v158_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v155_position)))))) _v144_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v160_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v161_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v160_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v163_haveTail : (PSigma (fun (_v162_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v162_previous) = _v160_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v163_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v160_position)))))) _v144_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) = (xmlSumElim% ((fun (_v164_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v149_rewriteIndex) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v165_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v149_rewriteIndex) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v149_rewriteIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) rfl ((fun
    (_v166_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v167_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v166_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v169_haveTail : (PSigma (fun (_v168_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v168_previous) = _v166_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v169_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v166_position)))) _v144_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPower_array_roundtrip
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v170_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v171_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v170_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v173_haveTail : (PSigma (fun (_v172_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v172_previous) = _v170_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v173_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v170_position)))) _v144_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v174_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v175_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ
    _v1_shorterLength (fun (_v176_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v181_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v177_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v178_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v177_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v180_haveTail : (PSigma (fun (_v179_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v179_previous) = _v177_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v180_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v177_position)))) _v176_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v186_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v182_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v183_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v182_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v185_haveTail : (PSigma (fun (_v184_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v184_previous) = _v182_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v185_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v182_position)))) _v176_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v187_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v188_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v187_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v190_haveTail : (PSigma (fun (_v189_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v189_previous) = _v187_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v190_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v187_position)))) _v176_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v191_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v191_rewriteNatural))) rfl (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_firstWeight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_firstWeight) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v192_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v193_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v192_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v195_haveTail : (PSigma (fun (_v194_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v194_previous) = _v192_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v195_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v192_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v196_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_firstWeight) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v197_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v198_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v197_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v200_haveTail : (PSigma (fun (_v199_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v199_previous) = _v197_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v200_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v197_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_firstWeight) _v196_rewriteNatural))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v201_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v202_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v201_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v204_haveTail : (PSigma (fun (_v203_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v203_previous) = _v201_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v204_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v201_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v205_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v206_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v207_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v206_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v209_haveTail : (PSigma (fun (_v208_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v208_previous) = _v206_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v209_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v206_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    _v205_rewriteNatural))) rfl (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v210_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v211_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v212_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v211_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v214_haveTail : (PSigma (fun (_v213_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v213_previous) = _v211_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v214_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v211_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v210_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v215_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v220_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v216_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v217_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v216_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v219_haveTail : (PSigma (fun (_v218_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v218_previous) = _v216_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v219_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v216_position)))) _v215_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v225_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v221_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v222_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v221_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v224_haveTail : (PSigma (fun (_v223_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v223_previous) = _v221_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v224_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v221_position)))) _v215_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v226_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v227_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v226_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v229_haveTail : (PSigma (fun (_v228_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v228_previous) = _v226_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v229_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v226_position)))) _v215_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (fun (_v230_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (fun (_v231_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v236_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v232_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v233_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v232_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v235_haveTail : (PSigma (fun (_v234_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v234_previous) = _v232_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v235_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v232_position)))))) _v231_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v241_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v237_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v238_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v237_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v240_haveTail : (PSigma (fun (_v239_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v239_previous) = _v237_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v240_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v237_position)))))) _v231_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v242_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v243_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v242_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v245_haveTail : (PSigma (fun (_v244_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v244_previous) = _v242_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v245_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v242_position)))))) _v231_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v230_rewriteNatural)) (pointwiseCongruenceOfNaturalSums
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v246_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v251_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v247_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v248_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v247_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v250_haveTail : (PSigma (fun (_v249_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v249_previous) = _v247_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v250_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v247_position)))))) _v246_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v256_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v252_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v253_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v252_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v255_haveTail : (PSigma (fun (_v254_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v254_previous) = _v252_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v255_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v252_position)))))) _v246_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v257_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v258_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v257_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v260_haveTail : (PSigma (fun (_v259_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v259_previous) = _v257_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v260_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v257_position)))))) _v246_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v261_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v266_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v262_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v263_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v262_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v265_haveTail : (PSigma (fun (_v264_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v264_previous) = _v262_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v265_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v262_position)))) _v261_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v271_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v267_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v268_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v267_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v270_haveTail : (PSigma (fun (_v269_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v269_previous) = _v267_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v270_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v267_position)))) _v261_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v272_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v273_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v272_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v275_haveTail : (PSigma (fun (_v274_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v274_previous) = _v272_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v275_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v272_position)))) _v261_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v276_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v277_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v278_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v277_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v280_haveTail : (PSigma (fun (_v279_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v279_previous) = _v277_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v280_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v277_position)))))) _v276_position) (fun
    (_v281_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((xmlSumElim% ((fun (_v286_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v282_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v283_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v282_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v285_haveTail : (PSigma (fun (_v284_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v284_previous) = _v282_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v285_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v282_position)))))) _v276_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v291_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v287_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v288_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v287_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v290_haveTail : (PSigma (fun (_v289_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v289_previous) = _v287_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v290_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v287_position)))))) _v276_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v292_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v293_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v292_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v295_haveTail : (PSigma (fun (_v294_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v294_previous) = _v292_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v295_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v292_position)))))) _v276_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) = (xmlSumElim% ((fun (_v296_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v281_rewriteIndex) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v297_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v281_rewriteIndex) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v281_rewriteIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) rfl
    ((fun (_v298_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v299_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v298_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v301_haveTail : (PSigma (fun (_v300_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v300_previous) = _v298_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v301_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v298_position)))) _v276_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPower_array_roundtrip
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v302_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v303_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v302_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v305_haveTail : (PSigma (fun (_v304_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v304_previous) = _v302_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v305_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v302_position)))) _v276_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v306_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v307_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ
    _v1_shorterLength (fun (_v308_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v313_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v309_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v310_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v309_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v312_haveTail : (PSigma (fun (_v311_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v311_previous) = _v309_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v312_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v309_position)))) _v308_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v318_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v314_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v315_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v314_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v317_haveTail : (PSigma (fun (_v316_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v316_previous) = _v314_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v317_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v314_position)))) _v308_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v319_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v320_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v319_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v322_haveTail : (PSigma (fun (_v321_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v321_previous) = _v319_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v322_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v319_position)))) _v308_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v3_firstWeight) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_firstWeight)) (fun (_v323_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_firstWeight) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v323_rewriteNatural)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (fun
    (_v324_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_firstWeight) (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_secondWeight (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v324_rewriteNatural))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_firstWeight (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_secondWeight (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_firstWeight)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun
    (_v325_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul _v3_firstWeight (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v4_secondWeight (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v325_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_firstWeight) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_comm _v3_firstWeight
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v3_firstWeight) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v3_firstWeight) (fun (_v326_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v326_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v3_firstWeight))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_firstWeight (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v3_firstWeight)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_firstWeight (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v3_firstWeight)))) _v5_firstSymbol _v12_zeroIndexEquality))) ((fun
    (_v328_successorIndexEquality : (PSigma (fun (_v327_predecessorIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v327_predecessorIndex) = _v5_firstSymbol)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (PSigma.fst _v328_successorIndexEquality)) (fun (_v329_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((massOfDecodedBinaryWord (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v330_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v331_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v330_position)) => _v329_rewriteIndex)) ((fun (_v333_haveTail : (PSigma (fun (_v332_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v332_previous) = _v330_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v333_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v330_position))))) _v3_firstWeight
    _v4_secondWeight) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul (massOfDecodedBinaryWord _v1_shorterLength
    _v2_suffixCode _v3_firstWeight _v4_secondWeight) (xmlSumElim% ((fun (_v334_firstBit :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v329_rewriteIndex) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v3_firstWeight)) ((fun (_v335_otherBit :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v329_rewriteIndex) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => _v4_secondWeight))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v329_rewriteIndex)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (xmlSumElim% ((fun (_v336_zeroIndexEquality :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (PSigma.fst
    _v328_successorIndexEquality))) => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun
    (_v337_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((massOfDecodedBinaryWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v338_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v339_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v338_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v337_rewriteIndex))) ((fun (_v341_haveTail : (PSigma (fun (_v340_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_shorterLength)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v340_previous) =
    _v338_position)))) => ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode) (PSigma.fst _v341_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v338_position))))) _v3_firstWeight
    _v4_secondWeight) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul (massOfDecodedBinaryWord _v1_shorterLength
    _v2_suffixCode _v3_firstWeight _v4_secondWeight) (xmlSumElim% ((fun (_v342_firstBit :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v337_rewriteIndex)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v3_firstWeight)) ((fun (_v343_otherBit :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v337_rewriteIndex)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => _v4_secondWeight))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v337_rewriteIndex)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v4_secondWeight)) (fun (_v344_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v345_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v346_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v345_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v348_haveTail : (PSigma (fun (_v347_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v347_previous) = _v345_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v348_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v345_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v349_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v350_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v349_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v352_haveTail : (PSigma (fun (_v351_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v351_previous) = _v349_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v352_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v349_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v344_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v353_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v354_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v353_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v356_haveTail : (PSigma (fun (_v355_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v355_previous) = _v353_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v356_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v353_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v357_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v358_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v359_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v358_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v361_haveTail : (PSigma (fun (_v360_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v360_previous) = _v358_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v361_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v358_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v362_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v363_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v362_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v365_haveTail : (PSigma (fun (_v364_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v364_previous) = _v362_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v365_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v362_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v357_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v366_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v367_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v366_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v369_haveTail : (PSigma (fun (_v368_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v368_previous) = _v366_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v369_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v366_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v370_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v371_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v372_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v371_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v374_haveTail : (PSigma (fun (_v373_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v373_previous) = _v371_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v374_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v371_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v375_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v376_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v375_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v378_haveTail : (PSigma (fun (_v377_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v377_previous) = _v375_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v378_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v375_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    _v370_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v379_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v380_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v379_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v382_haveTail : (PSigma (fun (_v381_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v381_previous) = _v379_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v382_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v379_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_firstWeight (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v383_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v384_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v383_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v386_haveTail : (PSigma (fun (_v385_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v385_previous) = _v383_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v386_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v383_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v387_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v388_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v389_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v388_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v391_haveTail : (PSigma (fun (_v390_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v390_previous) = _v388_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v391_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v388_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    _v387_rewriteNatural))) rfl (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v392_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v393_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v394_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v393_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v396_haveTail : (PSigma (fun (_v395_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v395_previous) = _v393_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v396_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v393_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v392_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v397_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v402_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v398_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v399_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v398_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v401_haveTail : (PSigma (fun (_v400_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v400_previous) = _v398_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v401_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v398_position)))) _v397_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v407_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v403_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v404_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v403_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v406_haveTail : (PSigma (fun (_v405_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v405_previous) = _v403_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v406_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v403_position)))) _v397_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v408_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v409_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v408_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v411_haveTail : (PSigma (fun (_v410_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v410_previous) = _v408_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v411_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v408_position)))) _v397_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (fun (_v412_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (fun (_v413_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v418_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v414_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v415_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v414_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v417_haveTail : (PSigma (fun (_v416_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v416_previous) = _v414_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v417_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v414_position)))))) _v413_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v423_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v419_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v420_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v419_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v422_haveTail : (PSigma (fun (_v421_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v421_previous) = _v419_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v422_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v419_position)))))) _v413_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v424_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v425_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v424_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v427_haveTail : (PSigma (fun (_v426_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v426_previous) = _v424_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v427_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v424_position)))))) _v413_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v412_rewriteNatural)) (pointwiseCongruenceOfNaturalSums
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v428_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v433_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v429_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v430_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v429_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v432_haveTail : (PSigma (fun (_v431_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v431_previous) = _v429_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v432_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v429_position)))))) _v428_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v438_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v434_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v435_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v434_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v437_haveTail : (PSigma (fun (_v436_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v436_previous) = _v434_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v437_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v434_position)))))) _v428_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v439_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v440_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v439_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v442_haveTail : (PSigma (fun (_v441_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v441_previous) = _v439_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v442_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v439_position)))))) _v428_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v443_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v448_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v444_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v445_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v444_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v447_haveTail : (PSigma (fun (_v446_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v446_previous) = _v444_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v447_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v444_position)))) _v443_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v453_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v449_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v450_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v449_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v452_haveTail : (PSigma (fun (_v451_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v451_previous) = _v449_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v452_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v449_position)))) _v443_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v454_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v455_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v454_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v457_haveTail : (PSigma (fun (_v456_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v456_previous) = _v454_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v457_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v454_position)))) _v443_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v458_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v459_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v460_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v459_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v462_haveTail : (PSigma (fun (_v461_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v461_previous) = _v459_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v462_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v459_position)))))) _v458_position) (fun
    (_v463_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((xmlSumElim% ((fun (_v468_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v464_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v465_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v464_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v467_haveTail : (PSigma (fun (_v466_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v466_previous) = _v464_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v467_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v464_position)))))) _v458_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v473_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v469_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v470_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v469_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v472_haveTail : (PSigma (fun (_v471_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v471_previous) = _v469_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v472_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v469_position)))))) _v458_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v474_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v475_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v474_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v477_haveTail : (PSigma (fun (_v476_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v476_previous) = _v474_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v477_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v474_position)))))) _v458_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) = (xmlSumElim% ((fun (_v478_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v463_rewriteIndex) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v479_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v463_rewriteIndex) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v463_rewriteIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) rfl ((fun
    (_v480_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v481_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v480_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v483_haveTail : (PSigma (fun (_v482_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v482_previous) = _v480_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v483_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v480_position)))) _v458_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPower_array_roundtrip
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v484_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v485_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v484_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v487_haveTail : (PSigma (fun (_v486_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v486_previous) = _v484_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v487_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v484_position)))) _v458_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v488_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v489_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ
    _v1_shorterLength (fun (_v490_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v495_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v491_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v492_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v491_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v494_haveTail : (PSigma (fun (_v493_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v493_previous) = _v491_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v494_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v491_position)))) _v490_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v500_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v496_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v497_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v496_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v499_haveTail : (PSigma (fun (_v498_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v498_previous) = _v496_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v499_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v496_position)))) _v490_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v501_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v502_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v501_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v504_haveTail : (PSigma (fun (_v503_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v503_previous) = _v501_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v504_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v501_position)))) _v490_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v4_secondWeight)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v505_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v506_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v505_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v508_haveTail : (PSigma (fun (_v507_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v507_previous) = _v505_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v508_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v505_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v509_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v510_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v511_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v510_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v513_haveTail : (PSigma (fun (_v512_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v512_previous) = _v510_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v513_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v510_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v509_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v4_secondWeight) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v514_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v515_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v516_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v515_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v518_haveTail : (PSigma (fun (_v517_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v517_previous) = _v515_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v518_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v515_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v514_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v519_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v520_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v519_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v522_haveTail : (PSigma (fun (_v521_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v521_previous) = _v519_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v522_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v519_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (fun (_v523_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v524_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v525_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v524_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v527_haveTail : (PSigma (fun (_v526_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v526_previous) = _v524_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v527_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v524_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    _v523_rewriteNatural))) rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (fun (_v528_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v529_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v530_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v529_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v532_haveTail : (PSigma (fun (_v531_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v531_previous) = _v529_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v532_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v529_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v528_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun (_v533_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (countActualBinarySymbol (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v534_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v535_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v534_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v537_haveTail : (PSigma (fun (_v536_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v536_previous) = _v534_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v537_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v534_position))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) _v533_rewriteNatural)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v538_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v543_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v539_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v540_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v539_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v542_haveTail : (PSigma (fun (_v541_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v541_previous) = _v539_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v542_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v539_position)))) _v538_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v548_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v544_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v545_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v544_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v547_haveTail : (PSigma (fun (_v546_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v546_previous) = _v544_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v547_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v544_position)))) _v538_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v549_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v550_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v549_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v552_haveTail : (PSigma (fun (_v551_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v551_previous) = _v549_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v552_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v549_position)))) _v538_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) (fun (_v553_rewriteNatural :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (fun (_v554_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v559_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v555_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v556_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v555_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v558_haveTail : (PSigma (fun (_v557_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v557_previous) = _v555_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v558_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v555_position)))))) _v554_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v564_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v560_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v561_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v560_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v563_haveTail : (PSigma (fun (_v562_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v562_previous) = _v560_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v563_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v560_position)))))) _v554_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v565_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v566_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v565_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v568_haveTail : (PSigma (fun (_v567_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v567_previous) = _v565_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v568_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v565_position)))))) _v554_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) _v553_rewriteNatural)) (pointwiseCongruenceOfNaturalSums
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v569_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v574_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v570_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v571_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v570_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v573_haveTail : (PSigma (fun (_v572_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v572_previous) = _v570_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v573_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v570_position)))))) _v569_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v579_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v575_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v576_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v575_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v578_haveTail : (PSigma (fun (_v577_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v577_previous) = _v575_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v578_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v575_position)))))) _v569_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v580_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v581_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v580_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v583_haveTail : (PSigma (fun (_v582_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v582_previous) = _v580_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v583_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v580_position)))))) _v569_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v584_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v589_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun (_v585_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v586_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v585_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v588_haveTail : (PSigma (fun (_v587_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v587_previous) = _v585_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v588_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v585_position)))) _v584_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v594_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v590_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v591_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v590_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v593_haveTail : (PSigma (fun (_v592_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v592_previous) = _v590_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v593_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v590_position)))) _v584_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v595_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v596_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v595_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v598_haveTail : (PSigma (fun (_v597_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v597_previous) = _v595_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v598_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v595_position)))) _v584_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))) (fun (_v599_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v600_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v601_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v600_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v603_haveTail : (PSigma (fun (_v602_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v602_previous) = _v600_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v603_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v600_position)))))) _v599_position) (fun
    (_v604_rewriteIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) =>
    ((xmlSumElim% ((fun (_v609_equalityReceipt : ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v605_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v606_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v605_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v608_haveTail : (PSigma (fun (_v607_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v607_previous) = _v605_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v608_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v605_position)))))) _v599_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v614_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v610_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v611_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v610_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v613_haveTail : (PSigma (fun (_v612_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v612_previous) = _v610_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v613_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v610_position)))))) _v599_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v615_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v616_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v615_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v618_haveTail : (PSigma (fun (_v617_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v617_previous) = _v615_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v618_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v615_position)))))) _v599_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))) = (xmlSumElim% ((fun (_v619_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v604_rewriteIndex) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v620_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v604_rewriteIndex) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v604_rewriteIndex) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))) rfl
    ((fun (_v621_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v622_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v621_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v624_haveTail : (PSigma (fun (_v623_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v623_previous) = _v621_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v624_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v621_position)))) _v599_position)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPower_array_roundtrip
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength) (fun (_v625_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v626_haveHead :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) = _v625_position)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun (_v628_haveTail : (PSigma (fun (_v627_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v627_previous) = _v625_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v628_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v625_position)))) _v599_position))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (xmlSumElim% ((fun (_v629_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) = (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun
    (_v630_inequalityReceipt : ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.sumNat_succ
    _v1_shorterLength (fun (_v631_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength))) => (xmlSumElim% ((fun (_v636_equalityReceipt :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v632_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v633_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v632_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v635_haveTail : (PSigma (fun (_v634_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v634_previous) = _v632_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v635_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v632_position)))) _v631_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) ((fun (_v641_inequalityReceipt :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v637_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v638_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v637_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v640_haveTail : (PSigma (fun (_v639_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v639_previous) = _v637_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v640_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v637_position)))) _v631_position)) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) → False) : Prop)) =>
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) ((fun
    (_v642_position : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v1_shorterLength))) => (xmlSumElim% ((fun (_v643_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v1_shorterLength) = _v642_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) ((fun
    (_v645_haveTail : (PSigma (fun (_v644_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v644_previous) = _v642_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v645_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v642_position)))) _v631_position))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (fun
    (_v646_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v646_rewriteNatural))) rfl (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v4_secondWeight)
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow_succ _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v4_secondWeight) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))))
    _v4_secondWeight) (fun (_v647_rewriteNatural : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v647_rewriteNatural (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) _v4_secondWeight))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v3_firstWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight (countActualBinarySymbol _v1_shorterLength
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))
    _v4_secondWeight)) (rdpc.MatrixMultiplicationExponent.FiniteData.mul_assoc (rdpc.MatrixMultiplicationExponent.FiniteData.pow
    _v3_firstWeight (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) (rdpc.MatrixMultiplicationExponent.FiniteData.pow _v4_secondWeight
    (countActualBinarySymbol _v1_shorterLength (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))) _v4_secondWeight))) (PSigma.fst _v328_successorIndexEquality)
    _v336_zeroIndexEquality))) ((fun (_v649_successorIndexEquality : (PSigma (fun (_v648_predecessorIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    _v648_predecessorIndex) = (PSigma.fst _v328_successorIndexEquality))))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v649_successorIndexEquality)) (fun (_v650_rewriteIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => ((massOfDecodedBinaryWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v651_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v652_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v651_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v650_rewriteIndex))) ((fun (_v654_haveTail : (PSigma (fun (_v653_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_shorterLength)) => ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v653_previous) =
    _v651_position)))) => ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) _v1_shorterLength _v2_suffixCode) (PSigma.fst _v654_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v651_position))))) _v3_firstWeight
    _v4_secondWeight) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul (massOfDecodedBinaryWord _v1_shorterLength
    _v2_suffixCode _v3_firstWeight _v4_secondWeight) (xmlSumElim% ((fun (_v655_firstBit :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v650_rewriteIndex)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v3_firstWeight)) ((fun (_v656_otherBit :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v650_rewriteIndex)) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => _v4_secondWeight))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v650_rewriteIndex)) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim ((massOfDecodedBinaryWord
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)
    (rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerEncode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength) (fun (_v657_position :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v1_shorterLength)))
    => (xmlSumElim% ((fun (_v658_haveHead : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v1_shorterLength) =
    _v657_position)) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v649_successorIndexEquality))))) ((fun (_v660_haveTail : (PSigma (fun (_v659_previous :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_shorterLength)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v1_shorterLength _v659_previous) = _v657_position)))) =>
    ((rdpc.MatrixMultiplicationExponent.TensorCalculus.finPowerDecode (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v1_shorterLength _v2_suffixCode) (PSigma.fst _v660_haveTail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v1_shorterLength _v657_position))))) _v3_firstWeight
    _v4_secondWeight) = (rdpc.MatrixMultiplicationExponent.FiniteData.mul (massOfDecodedBinaryWord _v1_shorterLength
    _v2_suffixCode _v3_firstWeight _v4_secondWeight) (xmlSumElim% ((fun (_v661_firstBit :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v649_successorIndexEquality)))) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => _v3_firstWeight)) ((fun (_v662_otherBit :
    ((((rdpc.MatrixMultiplicationExponent.FiniteData.finValue (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst _v649_successorIndexEquality)))) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) → False) : Prop)) => _v4_secondWeight))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (PSigma.fst
    _v649_successorIndexEquality)))) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))))) (PSigma.fst
    _v649_successorIndexEquality)) (PSigma.fst _v328_successorIndexEquality) (PSigma.snd _v649_successorIndexEquality))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero
    (PSigma.fst _v328_successorIndexEquality)))) _v5_firstSymbol (PSigma.snd _v328_successorIndexEquality))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) _v5_firstSymbol)))

end rdpc.MatrixMultiplicationExponent.SquarePowerRates.UpperConstruction.CatalyticInduction.TriplingWordCounts

end
