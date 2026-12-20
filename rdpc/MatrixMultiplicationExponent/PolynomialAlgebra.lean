import rdpc.MatrixMultiplicationExponent.FiniteData
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra
import rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums

set_option autoImplicit false
set_option inductive.autoPromoteIndices false

section
attribute [-instance] boolToProp boolToSort decPropToBool

namespace rdpc.MatrixMultiplicationExponent.PolynomialAlgebra

abbrev Monomial (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (rdpc.MatrixMultiplicationExponent.FiniteData.Array rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v1_n)

abbrev Polynomial (_v1_F : Type) (_v2_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : Type _ :=
  (PSigma (fun (_v3_termCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PSigma (fun (_v4_powers :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v2_n) _v3_termCount)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_termCount)))))

def fromTerms (_v1_F : Type) (_v2_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_termCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_powers : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial
    _v2_n) _v3_termCount)) (_v5_coefficients : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v3_termCount)) :
    (Polynomial _v1_F _v2_n) :=
  (PSigma.mk _v3_termCount (PSigma.mk _v4_powers _v5_coefficients))

def termCount (_v1_F : Type) (_v2_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_p : (Polynomial _v1_F _v2_n)) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  (PSigma.fst _v3_p)

def termCoefficients (_v1_F : Type) (_v2_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_p : (Polynomial _v1_F _v2_n))
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F (termCount _v1_F _v2_n _v3_p)) :=
  (PSigma.snd (PSigma.snd _v3_p))

def termPowers (_v1_F : Type) (_v2_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v3_p : (Polynomial _v1_F _v2_n)) :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v2_n) (termCount _v1_F _v2_n _v3_p)) :=
  (PSigma.fst (PSigma.snd _v3_p))

def add (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (Polynomial _v1_F _v3_n)) (_v5_right : (Polynomial _v1_F _v3_n))
    : (Polynomial _v1_F _v3_n) :=
  (fromTerms _v1_F _v3_n (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n
    _v5_right)) (fun (_v6_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) =>
    (xmlSumElim% ((fun (_v7_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    ((termPowers _v1_F _v3_n _v4_left) _v7_leftIndex))) ((fun (_v8_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_right))) => ((termPowers _v1_F _v3_n _v5_right) _v8_rightIndex)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)
    _v6_sumIndex)))) (fun (_v9_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) =>
    (xmlSumElim% ((fun (_v10_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    ((termCoefficients _v1_F _v3_n _v4_left) _v10_leftIndex))) ((fun (_v11_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) => ((termCoefficients _v1_F _v3_n
    _v5_right) _v11_rightIndex))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v4_left)
    (termCount _v1_F _v3_n _v5_right) _v9_sumIndex)))))

def zeroMonomial (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : (Monomial _v1_n) :=
  (fun (_v2_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_n)) => rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)

def constant (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_value : _v1_F) : (Polynomial _v1_F _v3_n) :=
  (fromTerms _v1_F _v3_n (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v5_powerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (zeroMonomial _v3_n)) (fun (_v6_coefficientIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => _v4_value))

def addMonomial (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left : (Monomial _v1_n)) (_v3_right : (Monomial _v1_n)) : (Monomial _v1_n) :=
  (fun (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_n)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_left _v4_index) (_v3_right _v4_index)))

def mul (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (Polynomial _v1_F _v3_n)) (_v5_right : (Polynomial _v1_F _v3_n))
    : (Polynomial _v1_F _v3_n) :=
  ((fun (_v7_productEquivalence : (rdpc.MatrixMultiplicationExponent.FiniteData.Equiv
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v4_left) (termCount _v1_F _v3_n _v5_right))) (PSigma (fun (_v6_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v4_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))))))
    => (fromTerms _v1_F _v3_n (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v4_left) (termCount _v1_F
    _v3_n _v5_right)) (fun (_v8_productIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) =>
    ((fun (_v10_factorIndices : (PSigma (fun (_v9_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_n _v4_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))))) => (addMonomial
    _v3_n ((termPowers _v1_F _v3_n _v4_left) (PSigma.fst _v10_factorIndices)) ((termPowers _v1_F _v3_n _v5_right) (PSigma.snd
    _v10_factorIndices)))) (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right))) (PSigma
    (fun (_v11_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right)))) _v7_productEquivalence
    _v8_productIndex))) (fun (_v12_productIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) =>
    ((fun (_v14_factorIndices : (PSigma (fun (_v13_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_n _v4_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_left) (PSigma.fst
    _v14_factorIndices)) ((termCoefficients _v1_F _v3_n _v5_right) (PSigma.snd _v14_factorIndices))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right))) (PSigma
    (fun (_v15_firstIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right)))) _v7_productEquivalence
    _v12_productIndex))))) (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v4_left)
    (termCount _v1_F _v3_n _v5_right)))

def neg (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_value : (Polynomial _v1_F _v3_n)) : (Polynomial _v1_F _v3_n) :=
  (fromTerms _v1_F _v3_n (termCount _v1_F _v3_n _v4_value) (termPowers _v1_F _v3_n _v4_value) (fun (_v5_coefficientIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_value))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_value)
    _v5_coefficientIndex))))

def monomialDecisionFlag (_v1_P : Prop) (_v2_decision : (xmlCoproduct% (_v1_P) (((_v1_P → False) : Prop)))) : Bool :=
  (xmlSumElim% ((fun (_v3_proof : _v1_P) => true)) ((fun (_v4_refutation : ((_v1_P → False) : Prop)) => false)) (_v2_decision))

def basisMonomial (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_n)) : (Monomial _v1_n) :=
  (fun (_v3_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_n)) => (XMLPrimitives.ifThenElse (monomialDecisionFlag
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v3_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n
    _v3_other) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))

def «variable» (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) :
    (Polynomial _v1_F _v3_n) :=
  (fromTerms _v1_F _v3_n (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v5_powerIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (basisMonomial _v3_n _v4_index)) (fun (_v6_coefficientIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))

def monomialDecision (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left : (Monomial _v1_n)) (_v3_right :
    (Monomial _v1_n)) : (xmlCoproduct% (((∀ (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_n)), ((_v2_left
    _v4_index) = (_v3_right _v4_index))) : Prop)) (((((∀ (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_n)),
    ((_v2_left _v5_index) = (_v3_right _v5_index))) : Prop) → False) : Prop))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v7_left : (Monomial _v6_length)), (∀ (_v8_right : (Monomial _v6_length)), (xmlCoproduct% (((∀ (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_length)), ((_v7_left _v9_index) = (_v8_right _v9_index))) : Prop))
    (((((∀ (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v6_length)), ((_v7_left _v10_index) = (_v8_right
    _v10_index))) : Prop) → False) : Prop)))))) (fun (_v11_left : (Monomial
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v12_right : (Monomial
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (xmlSumInl% (((∀ (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((_v11_left
    _v13_index) = (_v12_right _v13_index))) : Prop)) (((((∀ (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((_v11_left _v14_index) = (_v12_right _v14_index))) : Prop) → False)
    : Prop)) ((fun (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim
    ((_v11_left _v15_index) = (_v12_right _v15_index)) _v15_index)))))) (fun (_v16_previous :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v21_induction : (∀ (_v17_left : (Monomial _v16_previous)), (∀
    (_v18_right : (Monomial _v16_previous)), (xmlCoproduct% (((∀ (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v16_previous)), ((_v17_left _v19_index) = (_v18_right _v19_index))) : Prop)) (((((∀ (_v20_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)), ((_v17_left _v20_index) = (_v18_right _v20_index))) : Prop)
    → False) : Prop)))))) => (fun (_v22_left : (Monomial (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous)))
    => (fun (_v23_right : (Monomial (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))) => (xmlSumElim% ((fun
    (_v24_headEquality : ((_v22_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous)) = (_v23_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous)))) => (xmlSumElim% ((fun (_v28_tailEquality : ((∀
    (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)), (((fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v22_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v26_index))) _v25_index) = ((fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v23_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v27_index))) _v25_index))) : Prop)) => (xmlSumInl% (((∀
    (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previous))), ((_v22_left _v29_index) = (_v23_right _v29_index))) : Prop)) (((((∀ (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))),
    ((_v22_left _v30_index) = (_v23_right _v30_index))) : Prop) → False) : Prop)) ((fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))) =>
    (xmlSumElim% ((fun (_v32_isZero : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous) = _v31_index)) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v16_previous)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous) (fun (_v33_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))) =>
    ((_v22_left _v33_replacement) = (_v23_right _v33_replacement))) _v24_headEquality _v31_index _v32_isZero))) ((fun
    (_v35_isSuccessor : (PSigma (fun (_v34_previous : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v34_previous) = _v31_index)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous (PSigma.fst _v35_isSuccessor)) (fun (_v36_replacement :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))) =>
    ((_v22_left _v36_replacement) = (_v23_right _v36_replacement))) (_v28_tailEquality (PSigma.fst _v35_isSuccessor)) _v31_index
    (PSigma.snd _v35_isSuccessor)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v16_previous
    _v31_index)))))))) ((fun (_v40_tailUnequal : ((((∀ (_v37_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v16_previous)), (((fun (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v22_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v38_index))) _v37_index) = ((fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v23_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v39_index))) _v37_index))) : Prop) → False) : Prop)) =>
    (xmlSumInr% (((∀ (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))), ((_v22_left _v41_index) = (_v23_right _v41_index))) :
    Prop)) (((((∀ (_v42_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))), ((_v22_left _v42_index) = (_v23_right _v42_index))) :
    Prop) → False) : Prop)) ((fun (_v44_pointwise : ((∀ (_v43_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))), ((_v22_left _v43_index) = (_v23_right _v43_index))) :
    Prop)) => (_v40_tailUnequal (fun (_v45_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) =>
    (_v44_pointwise (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v45_index))))))))) ((_v21_induction
    (fun (_v46_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v22_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v46_index))) (fun (_v47_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_previous)) => (_v23_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v16_previous _v47_index)))))))) ((fun (_v48_headUnequal :
    ((((_v22_left (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous)) = (_v23_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous))) → False) : Prop)) => (xmlSumInr% (((∀ (_v49_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))),
    ((_v22_left _v49_index) = (_v23_right _v49_index))) : Prop)) (((((∀ (_v50_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))),
    ((_v22_left _v50_index) = (_v23_right _v50_index))) : Prop) → False) : Prop)) ((fun (_v52_pointwise : ((∀ (_v51_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v16_previous))),
    ((_v22_left _v51_index) = (_v23_right _v51_index))) : Prop)) => (_v48_headUnequal (_v52_pointwise
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous))))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (_v22_left
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous)) (_v23_right
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v16_previous))))))))) _v1_n) _v2_left _v3_right)

def monomialEqual (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left : (Monomial _v1_n)) (_v3_right : (Monomial _v1_n)) : Bool :=
  (monomialDecisionFlag ((∀ (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_n)), ((_v2_left _v4_index) =
    (_v3_right _v4_index))) : Prop) (monomialDecision _v1_n _v2_left _v3_right))

def coefficient (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_p : (Polynomial _v1_F _v3_n)) (_v5_exponents : (Monomial _v3_n)) :
    _v1_F :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_p) (fun (_v6_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_p))) => (XMLPrimitives.ifThenElse (monomialEqual
    _v3_n ((termPowers _v1_F _v3_n _v4_p) _v6_term) _v5_exponents) ((termCoefficients _v1_F _v3_n _v4_p) _v6_term)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))

abbrev PolynomialEq (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (Polynomial _v1_F _v3_n)) (_v5_right : (Polynomial _v1_F _v3_n))
    : Prop :=
  ((∀ (_v6_exponents : (Monomial _v3_n)), ((coefficient _v1_F _v2_ring _v3_n _v4_left _v6_exponents) = (coefficient _v1_F _v2_ring _v3_n _v5_right _v6_exponents))) : Prop)

theorem polynomialEq_refl (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_p : (Polynomial _v1_F _v3_n)) : (PolynomialEq _v1_F _v2_ring _v3_n
    _v4_p _v4_p) :=
  (fun (_v5_exponents : (Monomial _v3_n)) => rfl)

theorem polynomialEq_symm (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (Polynomial _v1_F _v3_n)) (_v5_right : (Polynomial _v1_F _v3_n))
    (_v6_agreement : (PolynomialEq _v1_F _v2_ring _v3_n _v4_left _v5_right)) : (PolynomialEq _v1_F _v2_ring _v3_n _v5_right
    _v4_left) :=
  (fun (_v7_exponents : (Monomial _v3_n)) => (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_n _v4_left _v7_exponents) (fun
    (_v8_replacement : _v1_F) => (@Eq _v1_F _v8_replacement (coefficient _v1_F _v2_ring _v3_n _v4_left _v7_exponents))) rfl
    (coefficient _v1_F _v2_ring _v3_n _v5_right _v7_exponents) (_v6_agreement _v7_exponents)))

theorem polynomialEq_trans (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_first : (Polynomial _v1_F _v3_n)) (_v5_middle : (Polynomial _v1_F
    _v3_n)) (_v6_last : (Polynomial _v1_F _v3_n)) (_v7_firstAgreement : (PolynomialEq _v1_F _v2_ring _v3_n _v4_first _v5_middle))
    (_v8_secondAgreement : (PolynomialEq _v1_F _v2_ring _v3_n _v5_middle _v6_last)) : (PolynomialEq _v1_F _v2_ring _v3_n _v4_first
    _v6_last) :=
  (fun (_v9_exponents : (Monomial _v3_n)) => (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_n _v5_middle _v9_exponents) (fun
    (_v10_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n _v4_first _v9_exponents) _v10_replacement))
    (_v7_firstAgreement _v9_exponents) (coefficient _v1_F _v2_ring _v3_n _v6_last _v9_exponents) (_v8_secondAgreement
    _v9_exponents)))

theorem coefficient_add (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (Polynomial _v1_F _v3_n)) (_v5_right : (Polynomial _v1_F _v3_n))
    (_v6_exponents : (Monomial _v3_n)) : ((coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_left _v5_right)
    _v6_exponents) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n
    _v4_left _v6_exponents) (coefficient _v1_F _v2_ring _v3_n _v5_right _v6_exponents))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)) (fun
    (_v7_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount
    _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) => (xmlSumElim% ((fun (_v8_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v4_left) _v8_leftIndex) _v6_exponents) ((termCoefficients _v1_F _v3_n _v4_left)
    _v8_leftIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) ((fun (_v9_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v5_right) _v9_rightIndex) _v6_exponents) ((termCoefficients _v1_F _v3_n
    _v5_right) _v9_rightIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)
    _v7_sumIndex))))) (fun (_v10_replacement : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right))
    (fun (_v11_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    ((termPowers _v1_F _v3_n (add _v1_F _v2_ring _v3_n _v4_left _v5_right)) _v11_sumIndex) _v6_exponents) ((termCoefficients _v1_F
    _v3_n (add _v1_F _v2_ring _v3_n _v4_left _v5_right)) _v11_sumIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) _v10_replacement)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)) (fun
    (_v12_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    ((termPowers _v1_F _v3_n (add _v1_F _v2_ring _v3_n _v4_left _v5_right)) _v12_sumIndex) _v6_exponents) ((termCoefficients _v1_F
    _v3_n (add _v1_F _v2_ring _v3_n _v4_left _v5_right)) _v12_sumIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) (fun (_v13_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) =>
    (xmlSumElim% ((fun (_v14_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (XMLPrimitives.ifThenElse (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v4_left) _v14_leftIndex) _v6_exponents)
    ((termCoefficients _v1_F _v3_n _v4_left) _v14_leftIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))) ((fun (_v15_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) =>
    (XMLPrimitives.ifThenElse (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v5_right) _v15_rightIndex) _v6_exponents)
    ((termCoefficients _v1_F _v3_n _v5_right) _v15_rightIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v4_left) (termCount _v1_F
    _v3_n _v5_right) _v13_sumIndex)))) (fun (_v16_sumIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) =>
    (xmlSumRec% ((fun (_v19_choice : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v4_left))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))))) =>
    ((XMLPrimitives.ifThenElse (monomialEqual _v3_n (xmlSumElim% ((fun (_v20_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => ((termPowers _v1_F _v3_n _v4_left)
    _v20_leftIndex))) ((fun (_v21_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v5_right))) => ((termPowers _v1_F _v3_n _v5_right) _v21_rightIndex))) (_v19_choice)) _v6_exponents) (xmlSumElim% ((fun
    (_v22_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => ((termCoefficients
    _v1_F _v3_n _v4_left) _v22_leftIndex))) ((fun (_v23_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v5_right))) => ((termCoefficients _v1_F _v3_n _v5_right) _v23_rightIndex))) (_v19_choice))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (xmlSumElim% ((fun (_v24_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v4_left) _v24_leftIndex) _v6_exponents) ((termCoefficients _v1_F _v3_n
    _v4_left) _v24_leftIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) ((fun (_v25_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v5_right) _v25_rightIndex) _v6_exponents) ((termCoefficients _v1_F _v3_n
    _v5_right) _v25_rightIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (_v19_choice)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)
    _v16_sumIndex)) ((fun (_v17_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left)))
    => rfl)) ((fun (_v18_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) =>
    rfl))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (fun (_v26_leftIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v4_left) _v26_leftIndex) _v6_exponents) ((termCoefficients _v1_F _v3_n
    _v4_left) _v26_leftIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_right) (fun (_v27_rightIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v5_right) _v27_rightIndex) _v6_exponents) ((termCoefficients _v1_F _v3_n
    _v5_right) _v27_rightIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_finSumSplit _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (termCount
    _v1_F _v3_n _v5_right) (fun (_v28_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v4_left))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v4_left) _v28_leftIndex)
    _v6_exponents) ((termCoefficients _v1_F _v3_n _v4_left) _v28_leftIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) (fun (_v29_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v5_right))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v5_right) _v29_rightIndex)
    _v6_exponents) ((termCoefficients _v1_F _v3_n _v5_right) _v29_rightIndex)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))

theorem add_congr (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (Polynomial _v1_F _v3_n)) (_v5_leftPrime : (Polynomial _v1_F
    _v3_n)) (_v6_right : (Polynomial _v1_F _v3_n)) (_v7_rightPrime : (Polynomial _v1_F _v3_n)) (_v8_leftAgreement : (PolynomialEq
    _v1_F _v2_ring _v3_n _v4_left _v5_leftPrime)) (_v9_rightAgreement : (PolynomialEq _v1_F _v2_ring _v3_n _v6_right
    _v7_rightPrime)) : (PolynomialEq _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_left _v6_right) (add _v1_F _v2_ring _v3_n
    _v5_leftPrime _v7_rightPrime)) :=
  (fun (_v10_exponents : (Monomial _v3_n)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (coefficient _v1_F _v2_ring _v3_n _v5_leftPrime _v10_exponents) (coefficient _v1_F _v2_ring _v3_n _v7_rightPrime
    _v10_exponents)) (fun (_v11_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n
    _v4_left _v6_right) _v10_exponents) _v11_replacement)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_left _v10_exponents) (coefficient _v1_F _v2_ring _v3_n _v6_right
    _v10_exponents)) (fun (_v12_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n
    _v4_left _v6_right) _v10_exponents) _v12_replacement)) (coefficient_add _v1_F _v2_ring _v3_n _v4_left _v6_right
    _v10_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n
    _v5_leftPrime _v10_exponents) (coefficient _v1_F _v2_ring _v3_n _v7_rightPrime _v10_exponents)) (@Eq.ndrec _v1_F (coefficient
    _v1_F _v2_ring _v3_n _v6_right _v10_exponents) (fun (_v13_replacement : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_left _v10_exponents)
    (coefficient _v1_F _v2_ring _v3_n _v6_right _v10_exponents)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (coefficient _v1_F _v2_ring _v3_n _v5_leftPrime _v10_exponents) _v13_replacement))) (@Eq.ndrec _v1_F (coefficient
    _v1_F _v2_ring _v3_n _v4_left _v10_exponents) (fun (_v14_replacement : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_left _v10_exponents)
    (coefficient _v1_F _v2_ring _v3_n _v6_right _v10_exponents)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring _v14_replacement (coefficient _v1_F _v2_ring _v3_n _v6_right _v10_exponents)))) rfl (coefficient _v1_F _v2_ring _v3_n
    _v5_leftPrime _v10_exponents) (_v8_leftAgreement _v10_exponents)) (coefficient _v1_F _v2_ring _v3_n _v7_rightPrime
    _v10_exponents) (_v9_rightAgreement _v10_exponents))) (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n
    _v5_leftPrime _v7_rightPrime) _v10_exponents) (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n
    _v5_leftPrime _v7_rightPrime) _v10_exponents) (fun (_v15_replacement : _v1_F) => (@Eq _v1_F _v15_replacement (coefficient
    _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v5_leftPrime _v7_rightPrime) _v10_exponents))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v5_leftPrime
    _v10_exponents) (coefficient _v1_F _v2_ring _v3_n _v7_rightPrime _v10_exponents)) (coefficient_add _v1_F _v2_ring _v3_n
    _v5_leftPrime _v7_rightPrime _v10_exponents))))

theorem coefficient_constant (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_value : _v1_F) (_v5_exponents : (Monomial _v3_n)) : ((coefficient _v1_F
    _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n _v4_value) _v5_exponents) = (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    (zeroMonomial _v3_n) _v5_exponents) _v4_value (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    (zeroMonomial _v3_n) _v5_exponents) _v4_value (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))

theorem coefficient_mul (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (Polynomial _v1_F _v3_n)) (_v5_right : (Polynomial _v1_F _v3_n))
    (_v6_exponents : (Monomial _v3_n)) : ((coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_left _v5_right)
    _v6_exponents) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (fun
    (_v7_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_right) (fun (_v8_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v7_leftTerm) ((termPowers _v1_F _v3_n _v5_right)
    _v8_rightTerm)) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v4_left) _v7_leftTerm) ((termCoefficients _v1_F _v3_n _v5_right) _v8_rightTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_right) (fun
    (_v9_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (fun (_v10_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v10_leftTerm) ((termPowers _v1_F _v3_n _v5_right)
    _v9_rightTerm)) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v4_left) _v10_leftTerm) ((termCoefficients _v1_F _v3_n _v5_right) _v9_rightTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (fun (_v11_replacement : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)) (fun (_v12_productIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v4_left) (termCount _v1_F _v3_n _v5_right)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n ((termPowers _v1_F _v3_n (mul
    _v1_F _v2_ring _v3_n _v4_left _v5_right)) _v12_productIndex) _v6_exponents) ((termCoefficients _v1_F _v3_n (mul _v1_F _v2_ring
    _v3_n _v4_left _v5_right)) _v12_productIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    _v11_replacement)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)) (fun
    (_v13_productIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v4_left) (termCount _v1_F _v3_n _v5_right))) (PSigma (fun (_v14_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v4_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n
    _v5_right)) _v13_productIndex))) ((termPowers _v1_F _v3_n _v5_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right))) (PSigma
    (fun (_v15_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n
    _v5_right)) _v13_productIndex)))) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v4_left) (termCount _v1_F _v3_n _v5_right))) (PSigma (fun (_v16_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v4_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n
    _v5_right)) _v13_productIndex))) ((termCoefficients _v1_F _v3_n _v5_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right))) (PSigma
    (fun (_v17_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n
    _v5_right)) _v13_productIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun
    (_v18_replacement : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)) (fun
    (_v19_productIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    ((termPowers _v1_F _v3_n (mul _v1_F _v2_ring _v3_n _v4_left _v5_right)) _v19_productIndex) _v6_exponents) ((termCoefficients
    _v1_F _v3_n (mul _v1_F _v2_ring _v3_n _v4_left _v5_right)) _v19_productIndex)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) _v18_replacement))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)) (fun (_v20_productIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v4_left) (termCount _v1_F _v3_n _v5_right)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n ((termPowers _v1_F _v3_n (mul
    _v1_F _v2_ring _v3_n _v4_left _v5_right)) _v20_productIndex) _v6_exponents) ((termCoefficients _v1_F _v3_n (mul _v1_F _v2_ring
    _v3_n _v4_left _v5_right)) _v20_productIndex) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun
    (_v21_productIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v4_left) (termCount _v1_F _v3_n _v5_right))) (PSigma (fun (_v22_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v4_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n
    _v5_right)) _v21_productIndex))) ((termPowers _v1_F _v3_n _v5_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right))) (PSigma
    (fun (_v23_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n
    _v5_right)) _v21_productIndex)))) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v4_left) (termCount _v1_F _v3_n _v5_right))) (PSigma (fun (_v24_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v4_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n
    _v5_right)) _v21_productIndex))) ((termCoefficients _v1_F _v3_n _v5_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right))) (PSigma
    (fun (_v25_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n
    _v5_right)) _v21_productIndex)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun
    (_v26_productIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v4_left) (termCount _v1_F _v3_n _v5_right)))) => rfl))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_right) (fun (_v27_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (fun (_v28_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v28_leftTerm) ((termPowers _v1_F _v3_n _v5_right)
    _v27_rightTerm)) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v4_left) _v28_leftTerm) ((termCoefficients _v1_F _v3_n _v5_right) _v27_rightTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_finProductEquiv _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left)
    (termCount _v1_F _v3_n _v5_right) (fun (_v29_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_n _v4_left))) => (fun (_v30_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v5_right))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left)
    _v29_leftTerm) ((termPowers _v1_F _v3_n _v5_right) _v30_rightTerm)) _v6_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_left) _v29_leftTerm)
    ((termCoefficients _v1_F _v3_n _v5_right) _v30_rightTerm)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (fun
    (_v31_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_right) (fun (_v32_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v31_leftTerm) ((termPowers _v1_F _v3_n _v5_right)
    _v32_rightTerm)) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v4_left) _v31_leftTerm) ((termCoefficients _v1_F _v3_n _v5_right) _v32_rightTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (fun (_v33_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_right) (fun (_v34_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v33_leftTerm) ((termPowers _v1_F _v3_n _v5_right)
    _v34_rightTerm)) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v4_left) _v33_leftTerm) ((termCoefficients _v1_F _v3_n _v5_right) _v34_rightTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (fun (_v35_replacement : _v1_F) => (@Eq _v1_F
    _v35_replacement (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (fun
    (_v36_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_right) (fun (_v37_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v36_leftTerm) ((termPowers _v1_F _v3_n _v5_right)
    _v37_rightTerm)) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v4_left) _v36_leftTerm) ((termCoefficients _v1_F _v3_n _v5_right) _v37_rightTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_right) (fun (_v38_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (fun (_v39_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v39_leftTerm) ((termPowers _v1_F _v3_n _v5_right)
    _v38_rightTerm)) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v4_left) _v39_leftTerm) ((termCoefficients _v1_F _v3_n _v5_right) _v38_rightTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (termCount _v1_F
    _v3_n _v5_right) (fun (_v40_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (fun (_v41_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) =>
    (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v40_leftTerm)
    ((termPowers _v1_F _v3_n _v5_right) _v41_rightTerm)) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v4_left) _v40_leftTerm) ((termCoefficients _v1_F _v3_n _v5_right) _v41_rightTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))))

theorem mul_add (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_first : (Polynomial _v1_F _v3_n)) (_v5_second : (Polynomial _v1_F
    _v3_n)) (_v6_third : (Polynomial _v1_F _v3_n)) : (PolynomialEq _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first (add
    _v1_F _v2_ring _v3_n _v5_second _v6_third)) (add _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first _v5_second) (mul
    _v1_F _v2_ring _v3_n _v4_first _v6_third))) :=
  (fun (_v7_exponents : (Monomial _v3_n)) => ((fun (_v10_joinedContributions : (∀ (_v8_firstTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))), (∀ (_v9_joinedTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n
    _v5_second) (termCount _v1_F _v3_n _v6_third)))), _v1_F))) => (fun (_v13_secondContributions : (∀ (_v11_firstTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))), (∀ (_v12_secondTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))), _v1_F))) => (fun
    (_v16_thirdContributions : (∀ (_v14_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v4_first))), (∀ (_v15_thirdTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))),
    _v1_F))) => (fun (_v19_splitContribution : ((∀ (_v17_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v4_first))), ((∀ (_v18_joinedTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)))),
    ((_v10_joinedContributions _v17_firstTerm _v18_joinedTerm) = (xmlSumElim% ((_v13_secondContributions _v17_firstTerm))
    ((_v16_thirdContributions _v17_firstTerm)) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n
    _v5_second) (termCount _v1_F _v3_n _v6_third) _v18_joinedTerm))))) : Prop)) : Prop)) => (fun (_v21_expandedLeftProduct :
    ((coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first (add _v1_F _v2_ring _v3_n _v5_second _v6_third))
    _v7_exponents) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun
    (_v20_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)) (_v10_joinedContributions _v20_firstTerm)))))) => (fun
    (_v23_expandedSecondProduct : ((coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first _v5_second)
    _v7_exponents) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun
    (_v22_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second)
    (_v13_secondContributions _v22_firstTerm)))))) => (fun (_v25_expandedThirdProduct : ((coefficient _v1_F _v2_ring _v3_n (mul
    _v1_F _v2_ring _v3_n _v4_first _v6_third) _v7_exponents) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (termCount _v1_F _v3_n _v4_first) (fun (_v24_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_n _v4_first))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third)
    (_v16_thirdContributions _v24_firstTerm)))))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun
    (_v26_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second)
    (_v13_secondContributions _v26_firstTerm)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount
    _v1_F _v3_n _v4_first) (fun (_v27_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v4_first))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third)
    (_v16_thirdContributions _v27_firstTerm))))) (fun (_v28_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n
    (mul _v1_F _v2_ring _v3_n _v4_first (add _v1_F _v2_ring _v3_n _v5_second _v6_third)) _v7_exponents) _v28_replacement))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun
    (_v29_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)) (_v10_joinedContributions _v29_firstTerm)))) (fun
    (_v30_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first (add _v1_F
    _v2_ring _v3_n _v5_second _v6_third)) _v7_exponents) _v30_replacement)) _v21_expandedLeftProduct
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_n _v4_first) (fun (_v31_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v4_first))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n
    _v5_second) (_v13_secondContributions _v31_firstTerm)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (termCount _v1_F _v3_n _v4_first) (fun (_v32_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_n _v4_first))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third)
    (_v16_thirdContributions _v32_firstTerm))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_n _v4_first) (fun (_v33_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v4_first))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second)
    (_v13_secondContributions _v33_firstTerm)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount
    _v1_F _v3_n _v6_third) (_v16_thirdContributions _v33_firstTerm))))) (fun (_v34_replacement : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun (_v35_firstTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)) (_v10_joinedContributions _v35_firstTerm))))
    _v34_replacement)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first)
    (fun (_v36_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)) (_v10_joinedContributions _v36_firstTerm))) (fun
    (_v37_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_n _v5_second) (_v13_secondContributions _v37_firstTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (_v16_thirdContributions
    _v37_firstTerm)))) (fun (_v38_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v4_first))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)) (fun
    (_v39_joinedTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)))) => (xmlSumElim% ((_v13_secondContributions
    _v38_firstTerm)) ((_v16_thirdContributions _v38_firstTerm)) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third) _v39_joinedTerm))))) (fun (_v40_replacement : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third))
    (_v10_joinedContributions _v38_firstTerm)) _v40_replacement)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third)) (_v10_joinedContributions _v38_firstTerm) (fun (_v41_joinedTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n
    _v5_second) (termCount _v1_F _v3_n _v6_third)))) => (xmlSumElim% ((_v13_secondContributions _v38_firstTerm))
    ((_v16_thirdContributions _v38_firstTerm)) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n
    _v5_second) (termCount _v1_F _v3_n _v6_third) _v41_joinedTerm)))) (fun (_v42_joinedTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n
    _v5_second) (termCount _v1_F _v3_n _v6_third)))) => (_v19_splitContribution _v38_firstTerm _v42_joinedTerm)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_n _v5_second) (_v13_secondContributions _v38_firstTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (_v16_thirdContributions
    _v38_firstTerm))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_finSumSplit _v1_F _v2_ring (termCount _v1_F _v3_n
    _v5_second) (termCount _v1_F _v3_n _v6_third) (_v13_secondContributions _v38_firstTerm) (_v16_thirdContributions
    _v38_firstTerm))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun (_v43_firstTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second)
    (_v13_secondContributions _v43_firstTerm)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount
    _v1_F _v3_n _v4_first) (fun (_v44_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v4_first))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third)
    (_v16_thirdContributions _v44_firstTerm))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_add _v1_F _v2_ring
    (termCount _v1_F _v3_n _v4_first) (fun (_v45_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_n _v4_first))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second)
    (_v13_secondContributions _v45_firstTerm))) (fun (_v46_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v4_first))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F
    _v3_n _v6_third) (_v16_thirdContributions _v46_firstTerm)))))) (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n
    (mul _v1_F _v2_ring _v3_n _v4_first _v5_second) (mul _v1_F _v2_ring _v3_n _v4_first _v6_third)) _v7_exponents) (@Eq.ndrec
    _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first _v5_second) (mul _v1_F
    _v2_ring _v3_n _v4_first _v6_third)) _v7_exponents) (fun (_v47_replacement : _v1_F) => (@Eq _v1_F _v47_replacement
    (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first _v5_second) (mul _v1_F
    _v2_ring _v3_n _v4_first _v6_third)) _v7_exponents))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun (_v48_firstTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second)
    (_v13_secondContributions _v48_firstTerm)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount
    _v1_F _v3_n _v4_first) (fun (_v49_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v4_first))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third)
    (_v16_thirdContributions _v49_firstTerm))))) (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n
    _v4_first _v6_third) _v7_exponents) (fun (_v50_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F
    _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first _v5_second) (mul _v1_F _v2_ring _v3_n _v4_first _v6_third)) _v7_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_n _v4_first) (fun (_v51_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v4_first))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n
    _v5_second) (_v13_secondContributions _v51_firstTerm)))) _v50_replacement))) (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring
    _v3_n (mul _v1_F _v2_ring _v3_n _v4_first _v5_second) _v7_exponents) (fun (_v52_replacement : _v1_F) => (@Eq _v1_F
    (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first _v5_second) (mul _v1_F
    _v2_ring _v3_n _v4_first _v6_third)) _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    _v52_replacement (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first _v6_third) _v7_exponents))))
    (coefficient_add _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first _v5_second) (mul _v1_F _v2_ring _v3_n _v4_first
    _v6_third) _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n
    _v4_first) (fun (_v53_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second)
    (_v13_secondContributions _v53_firstTerm)))) _v23_expandedSecondProduct) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun (_v54_firstTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v4_first))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F
    _v3_n _v6_third) (_v16_thirdContributions _v54_firstTerm)))) _v25_expandedThirdProduct)))))))))) (fun (_v55_firstTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) => (fun (_v56_joinedTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n
    _v5_second) (termCount _v1_F _v3_n _v6_third)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial _v3_n
    ((termPowers _v1_F _v3_n _v4_first) _v55_firstTerm) ((termPowers _v1_F _v3_n (add _v1_F _v2_ring _v3_n _v5_second _v6_third))
    _v56_joinedTerm)) _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v4_first) _v55_firstTerm) ((termCoefficients _v1_F _v3_n (add _v1_F _v2_ring _v3_n _v5_second _v6_third))
    _v56_joinedTerm)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun (_v57_firstTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) => (fun (_v58_secondTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v57_firstTerm) ((termPowers _v1_F _v3_n
    _v5_second) _v58_secondTerm)) _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_first) _v57_firstTerm) ((termCoefficients _v1_F _v3_n _v5_second) _v58_secondTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun (_v59_firstTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) => (fun (_v60_thirdTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v59_firstTerm) ((termPowers _v1_F _v3_n
    _v6_third) _v60_thirdTerm)) _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_first) _v59_firstTerm) ((termCoefficients _v1_F _v3_n _v6_third) _v60_thirdTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun (_v61_firstTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) => (fun (_v62_joinedTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n
    _v5_second) (termCount _v1_F _v3_n _v6_third)))) => (xmlSumRec% ((fun (_v65_termSource : (xmlCoproduct%
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))))) => ((XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v61_firstTerm) (xmlSumElim% ((fun
    (_v66_secondTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) => ((termPowers
    _v1_F _v3_n _v5_second) _v66_secondTerm))) ((fun (_v67_thirdTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v6_third))) => ((termPowers _v1_F _v3_n _v6_third) _v67_thirdTerm))) (_v65_termSource)))
    _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first)
    _v61_firstTerm) (xmlSumElim% ((fun (_v68_secondTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v5_second))) => ((termCoefficients _v1_F _v3_n _v5_second) _v68_secondTerm))) ((fun (_v69_thirdTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => ((termCoefficients _v1_F _v3_n
    _v6_third) _v69_thirdTerm))) (_v65_termSource))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) =
    (xmlSumElim% ((fun (_v70_secondTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second)))
    => (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v61_firstTerm)
    ((termPowers _v1_F _v3_n _v5_second) _v70_secondTerm)) _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v61_firstTerm) ((termCoefficients _v1_F _v3_n _v5_second)
    _v70_secondTerm)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) ((fun (_v71_thirdTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v61_firstTerm) ((termPowers _v1_F _v3_n
    _v6_third) _v71_thirdTerm)) _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_first) _v61_firstTerm) ((termCoefficients _v1_F _v3_n _v6_third) _v71_thirdTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (_v65_termSource)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third) _v62_joinedTerm)) ((fun (_v63_secondTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v5_second))) => rfl)) ((fun (_v64_thirdTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v6_third))) => rfl))))) (coefficient_mul _v1_F _v2_ring _v3_n _v4_first (add _v1_F _v2_ring _v3_n _v5_second _v6_third)
    _v7_exponents) (coefficient_mul _v1_F _v2_ring _v3_n _v4_first _v5_second _v7_exponents) (coefficient_mul _v1_F _v2_ring _v3_n
    _v4_first _v6_third _v7_exponents)))

theorem add_assoc (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_first : (Polynomial _v1_F _v3_n)) (_v5_second : (Polynomial _v1_F
    _v3_n)) (_v6_third : (Polynomial _v1_F _v3_n)) : (PolynomialEq _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (add _v1_F
    _v2_ring _v3_n _v4_first _v5_second) _v6_third) (add _v1_F _v2_ring _v3_n _v4_first (add _v1_F _v2_ring _v3_n _v5_second
    _v6_third))) :=
  (fun (_v7_exponents : (Monomial _v3_n)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (coefficient _v1_F _v2_ring _v3_n _v4_first _v7_exponents) (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n
    _v5_second _v6_third) _v7_exponents)) (fun (_v8_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (add
    _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_first _v5_second) _v6_third) _v7_exponents) _v8_replacement)) (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_first
    _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n
    _v5_second _v7_exponents) (coefficient _v1_F _v2_ring _v3_n _v6_third _v7_exponents))) (fun (_v9_replacement : _v1_F) => (@Eq
    _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_first _v5_second) _v6_third)
    _v7_exponents) _v9_replacement)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_first _v7_exponents)
    (coefficient _v1_F _v2_ring _v3_n _v5_second _v7_exponents)) (coefficient _v1_F _v2_ring _v3_n _v6_third _v7_exponents)) (fun
    (_v10_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n
    _v4_first _v5_second) _v6_third) _v7_exponents) _v10_replacement)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring
    _v3_n _v4_first _v5_second) _v7_exponents) (coefficient _v1_F _v2_ring _v3_n _v6_third _v7_exponents)) (fun (_v11_replacement
    : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_first
    _v5_second) _v6_third) _v7_exponents) _v11_replacement)) (coefficient_add _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n
    _v4_first _v5_second) _v6_third _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_first _v7_exponents)
    (coefficient _v1_F _v2_ring _v3_n _v5_second _v7_exponents)) (coefficient _v1_F _v2_ring _v3_n _v6_third _v7_exponents))
    (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_first _v5_second) _v7_exponents) (fun
    (_v12_replacement : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient
    _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_first _v5_second) _v7_exponents) (coefficient _v1_F _v2_ring _v3_n
    _v6_third _v7_exponents)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v12_replacement (coefficient
    _v1_F _v2_ring _v3_n _v6_third _v7_exponents)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (coefficient _v1_F _v2_ring _v3_n _v4_first _v7_exponents) (coefficient _v1_F _v2_ring _v3_n _v5_second _v7_exponents))
    (coefficient_add _v1_F _v2_ring _v3_n _v4_first _v5_second _v7_exponents)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_first _v7_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v5_second
    _v7_exponents) (coefficient _v1_F _v2_ring _v3_n _v6_third _v7_exponents)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_assoc _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_first
    _v7_exponents) (coefficient _v1_F _v2_ring _v3_n _v5_second _v7_exponents) (coefficient _v1_F _v2_ring _v3_n _v6_third
    _v7_exponents))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n
    _v4_first _v7_exponents) (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v5_second _v6_third) _v7_exponents))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n
    _v5_second _v7_exponents) (coefficient _v1_F _v2_ring _v3_n _v6_third _v7_exponents)) (fun (_v13_replacement : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_first
    _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n
    _v5_second _v7_exponents) (coefficient _v1_F _v2_ring _v3_n _v6_third _v7_exponents)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_first _v7_exponents)
    _v13_replacement))) rfl (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v5_second _v6_third) _v7_exponents)
    (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v5_second _v6_third) _v7_exponents) (fun
    (_v14_replacement : _v1_F) => (@Eq _v1_F _v14_replacement (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n
    _v5_second _v6_third) _v7_exponents))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient
    _v1_F _v2_ring _v3_n _v5_second _v7_exponents) (coefficient _v1_F _v2_ring _v3_n _v6_third _v7_exponents)) (coefficient_add
    _v1_F _v2_ring _v3_n _v5_second _v6_third _v7_exponents)))) (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n
    _v4_first (add _v1_F _v2_ring _v3_n _v5_second _v6_third)) _v7_exponents) (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_n
    (add _v1_F _v2_ring _v3_n _v4_first (add _v1_F _v2_ring _v3_n _v5_second _v6_third)) _v7_exponents) (fun (_v15_replacement :
    _v1_F) => (@Eq _v1_F _v15_replacement (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_first (add _v1_F
    _v2_ring _v3_n _v5_second _v6_third)) _v7_exponents))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (coefficient _v1_F _v2_ring _v3_n _v4_first _v7_exponents) (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n
    _v5_second _v6_third) _v7_exponents)) (coefficient_add _v1_F _v2_ring _v3_n _v4_first (add _v1_F _v2_ring _v3_n _v5_second
    _v6_third) _v7_exponents))))

theorem coefficient_neg (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_value : (Polynomial _v1_F _v3_n)) (_v5_exponents : (Monomial _v3_n)) :
    ((coefficient _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_value) _v5_exponents) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_value
    _v5_exponents))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_value) (fun
    (_v6_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_value))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    ((termPowers _v1_F _v3_n _v4_value) _v6_term) _v5_exponents) ((termCoefficients _v1_F _v3_n _v4_value) _v6_term)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (fun (_v7_replacement : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_value) (fun (_v8_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_value))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v4_value) _v8_term) _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_value) _v8_term))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) _v7_replacement))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_n _v4_value) (fun (_v9_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_value))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v4_value) _v9_term) _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_value) _v9_term))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v10_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_value))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    ((termPowers _v1_F _v3_n _v4_value) _v10_term) _v5_exponents) ((termCoefficients _v1_F _v3_n _v4_value) _v10_term)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun (_v11_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_value))) => (@Bool.rec (fun (_v12_condition :
    Bool) => ((XMLPrimitives.ifThenElse _v12_condition (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_value) _v11_term)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (XMLPrimitives.ifThenElse _v12_condition
    ((termCoefficients _v1_F _v3_n _v4_value) _v11_term) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v13_replacement : _v1_F) => (@Eq _v1_F
    _v13_replacement (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_zero _v1_F _v2_ring)) rfl (monomialEqual _v3_n ((termPowers _v1_F _v3_n
    _v4_value) _v11_term) _v5_exponents)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_value) (fun (_v14_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_value))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v4_value) _v14_term) _v5_exponents) ((termCoefficients _v1_F _v3_n _v4_value)
    _v14_term) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_neg _v1_F _v2_ring (termCount _v1_F _v3_n _v4_value) (fun (_v15_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_value))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v4_value) _v15_term) _v5_exponents) ((termCoefficients _v1_F _v3_n _v4_value)
    _v15_term) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))

theorem neg_add (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_p : (Polynomial _v1_F _v3_n)) : (PolynomialEq _v1_F _v2_ring _v3_n (add
    _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_p) _v4_p) (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) :=
  (fun (_v5_exponents : (Monomial _v3_n)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (coefficient _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_p) _v5_exponents) (coefficient _v1_F _v2_ring _v3_n _v4_p
    _v5_exponents)) (fun (_v6_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (neg
    _v1_F _v2_ring _v3_n _v4_p) _v4_p) _v5_exponents) _v6_endpoint)) (coefficient_add _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring
    _v3_n _v4_p) _v4_p _v5_exponents) (coefficient _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v5_exponents) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents)) (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents)) (fun
    (_v7_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F
    _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_p) _v5_exponents) (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents))
    _v7_endpoint)) (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_p) _v5_exponents) (fun
    (_v8_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F
    _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_p) _v5_exponents) (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v8_endpoint (coefficient _v1_F _v2_ring _v3_n _v4_p
    _v5_exponents)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n
    _v4_p _v5_exponents)) (coefficient_neg _v1_F _v2_ring _v3_n _v4_p _v5_exponents)) (coefficient _v1_F _v2_ring _v3_n (constant
    _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v5_exponents) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (fun (_v9_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents)) (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents))
    _v9_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_p
    _v5_exponents)) (coefficient _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v5_exponents) (@Eq.ndrec _v1_F
    (XMLPrimitives.ifThenElse (monomialEqual _v3_n (zeroMonomial _v3_n) _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v10_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) _v10_endpoint)) (@Bool.rec (fun (_v11_flag : Bool) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) = (XMLPrimitives.ifThenElse _v11_flag (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl rfl (monomialEqual _v3_n (zeroMonomial _v3_n)
    _v5_exponents)) (coefficient _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v5_exponents) (@Eq.ndrec _v1_F (coefficient _v1_F
    _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    _v5_exponents) (fun (_v12_endpoint : _v1_F) => (@Eq _v1_F _v12_endpoint (coefficient _v1_F _v2_ring _v3_n (constant _v1_F
    _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v5_exponents))) rfl
    (XMLPrimitives.ifThenElse (monomialEqual _v3_n (zeroMonomial _v3_n) _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (coefficient_constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) _v5_exponents)))))))

theorem add_comm (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (Polynomial _v1_F _v3_n)) (_v5_right : (Polynomial _v1_F _v3_n))
    : (PolynomialEq _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_left _v5_right) (add _v1_F _v2_ring _v3_n _v5_right
    _v4_left)) :=
  (fun (_v6_exponents : (Monomial _v3_n)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (coefficient _v1_F _v2_ring _v3_n _v5_right _v6_exponents) (coefficient _v1_F _v2_ring _v3_n _v4_left _v6_exponents)) (fun
    (_v7_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_left _v5_right)
    _v6_exponents) _v7_replacement)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (coefficient _v1_F _v2_ring _v3_n _v4_left _v6_exponents) (coefficient _v1_F _v2_ring _v3_n _v5_right _v6_exponents)) (fun
    (_v8_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_left _v5_right)
    _v6_exponents) _v8_replacement)) (coefficient_add _v1_F _v2_ring _v3_n _v4_left _v5_right _v6_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v5_right _v6_exponents)
    (coefficient _v1_F _v2_ring _v3_n _v4_left _v6_exponents)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_comm _v1_F
    _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_left _v6_exponents) (coefficient _v1_F _v2_ring _v3_n _v5_right
    _v6_exponents))) (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v5_right _v4_left) _v6_exponents) (@Eq.ndrec
    _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v5_right _v4_left) _v6_exponents) (fun (_v9_replacement :
    _v1_F) => (@Eq _v1_F _v9_replacement (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v5_right _v4_left)
    _v6_exponents))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n
    _v5_right _v6_exponents) (coefficient _v1_F _v2_ring _v3_n _v4_left _v6_exponents)) (coefficient_add _v1_F _v2_ring _v3_n
    _v5_right _v4_left _v6_exponents))))

theorem add_zero (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_p : (Polynomial _v1_F _v3_n)) : (PolynomialEq _v1_F _v2_ring _v3_n (add
    _v1_F _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring))) _v4_p) :=
  (fun (_v5_exponents : (Monomial _v3_n)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents) (coefficient _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v5_exponents)) (fun (_v6_endpoint : _v1_F) => (@Eq
    _v1_F (coefficient _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) _v5_exponents) _v6_endpoint)) (coefficient_add _v1_F
    _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    _v5_exponents) (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents)
    (XMLPrimitives.ifThenElse (monomialEqual _v3_n (zeroMonomial _v3_n) _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) (fun (_v7_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents) (coefficient _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring
    _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v5_exponents)) _v7_endpoint)) (@Eq.ndrec _v1_F
    (coefficient _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)) _v5_exponents) (fun (_v8_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents) (coefficient _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring
    _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v5_exponents))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents)
    _v8_endpoint))) rfl (XMLPrimitives.ifThenElse (monomialEqual _v3_n (zeroMonomial _v3_n) _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (coefficient_constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) _v5_exponents)) (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v9_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents)
    (XMLPrimitives.ifThenElse (monomialEqual _v3_n (zeroMonomial _v3_n) _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) _v9_endpoint)) (@Eq.ndrec _v1_F (XMLPrimitives.ifThenElse (monomialEqual _v3_n (zeroMonomial _v3_n)
    _v5_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v10_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents)
    (XMLPrimitives.ifThenElse (monomialEqual _v3_n (zeroMonomial _v3_n) _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_p
    _v5_exponents) _v10_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (@Bool.rec (fun
    (_v11_flag : Bool) => ((XMLPrimitives.ifThenElse _v11_flag (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) rfl rfl (monomialEqual _v3_n (zeroMonomial _v3_n)
    _v5_exponents))) (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_p
    _v5_exponents))))))

theorem zero_add (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_p : (Polynomial _v1_F _v3_n)) : (PolynomialEq _v1_F _v2_ring _v3_n (add
    _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    _v4_p) _v4_p) :=
  (polynomialEq_trans _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v4_p) (add _v1_F _v2_ring _v3_n _v4_p (constant _v1_F
    _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) _v4_p (add_comm _v1_F _v2_ring _v3_n
    (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v4_p) (add_zero _v1_F
    _v2_ring _v3_n _v4_p))

theorem add_left_cancel (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_x : (Polynomial _v1_F _v3_n)) (_v5_y : (Polynomial _v1_F _v3_n)) (_v6_z
    : (Polynomial _v1_F _v3_n)) (_v7_equalSums : (PolynomialEq _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n _v4_x _v5_y) (add
    _v1_F _v2_ring _v3_n _v4_x _v6_z))) : (PolynomialEq _v1_F _v2_ring _v3_n _v5_y _v6_z) :=
  (polynomialEq_trans _v1_F _v2_ring _v3_n _v5_y (add _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v6_z) _v6_z (polynomialEq_trans _v1_F _v2_ring _v3_n
    _v5_y (add _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_x) _v4_x) _v6_z) (add _v1_F _v2_ring
    _v3_n (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v6_z)
    (polynomialEq_trans _v1_F _v2_ring _v3_n _v5_y (add _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_x) (add _v1_F _v2_ring
    _v3_n _v4_x _v6_z)) (add _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_x) _v4_x) _v6_z)
    (polynomialEq_trans _v1_F _v2_ring _v3_n _v5_y (add _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_x) (add _v1_F _v2_ring
    _v3_n _v4_x _v5_y)) (add _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_x) (add _v1_F _v2_ring _v3_n _v4_x _v6_z))
    (polynomialEq_trans _v1_F _v2_ring _v3_n _v5_y (add _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n
    _v4_x) _v4_x) _v5_y) (add _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_x) (add _v1_F _v2_ring _v3_n _v4_x _v5_y))
    (polynomialEq_trans _v1_F _v2_ring _v3_n _v5_y (add _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v5_y) (add _v1_F _v2_ring _v3_n (add _v1_F _v2_ring
    _v3_n (neg _v1_F _v2_ring _v3_n _v4_x) _v4_x) _v5_y) (polynomialEq_symm _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n
    (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v5_y) _v5_y (zero_add
    _v1_F _v2_ring _v3_n _v5_y)) (add_congr _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (add _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n
    _v4_x) _v4_x) _v5_y _v5_y (polynomialEq_symm _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_x)
    _v4_x) (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (neg_add _v1_F
    _v2_ring _v3_n _v4_x)) (polynomialEq_refl _v1_F _v2_ring _v3_n _v5_y))) (add_assoc _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring
    _v3_n _v4_x) _v4_x _v5_y)) (add_congr _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_x) (neg _v1_F _v2_ring _v3_n _v4_x)
    (add _v1_F _v2_ring _v3_n _v4_x _v5_y) (add _v1_F _v2_ring _v3_n _v4_x _v6_z) (polynomialEq_refl _v1_F _v2_ring _v3_n (neg
    _v1_F _v2_ring _v3_n _v4_x)) _v7_equalSums)) (polynomialEq_symm _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (add _v1_F
    _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_x) _v4_x) _v6_z) (add _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_x) (add
    _v1_F _v2_ring _v3_n _v4_x _v6_z)) (add_assoc _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_x) _v4_x _v6_z))) (add_congr
    _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_x) _v4_x) (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v6_z _v6_z (neg_add _v1_F _v2_ring _v3_n _v4_x)
    (polynomialEq_refl _v1_F _v2_ring _v3_n _v6_z))) (zero_add _v1_F _v2_ring _v3_n _v6_z))

theorem monomialDecisionFlag_false (_v1_P : Prop) (_v2_decision : (xmlCoproduct% (_v1_P) (((_v1_P → False) : Prop))))
    (_v3_negative : ((_v1_P → False) : Prop)) : ((monomialDecisionFlag _v1_P _v2_decision) = false) :=
  (xmlSumRec% ((fun (_v6_decision : (xmlCoproduct% (_v1_P) (((_v1_P → False) : Prop)))) => ((monomialDecisionFlag _v1_P
    _v6_decision) = false))) (_v2_decision) ((fun (_v4_equalProof : _v1_P) => (@False.elim (true = false) (_v3_negative
    _v4_equalProof)))) ((fun (_v5_unequalProof : ((_v1_P → False) : Prop)) => rfl)))

theorem monomialDecisionFlag_spec (_v1_P : Prop) (_v2_decision : (xmlCoproduct% (_v1_P) (((_v1_P → False) : Prop)))) : (And
    ((((monomialDecisionFlag _v1_P _v2_decision) = true) → _v1_P) : Prop) ((_v1_P → ((monomialDecisionFlag _v1_P _v2_decision) =
    true)) : Prop)) :=
  (xmlSumRec% ((fun (_v10_decision : (xmlCoproduct% (_v1_P) (((_v1_P → False) : Prop)))) => (And ((((monomialDecisionFlag _v1_P
    _v10_decision) = true) → _v1_P) : Prop) ((_v1_P → ((monomialDecisionFlag _v1_P _v10_decision) = true)) : Prop))))
    (_v2_decision) ((fun (_v3_equalProof : _v1_P) => (And.intro (fun (_v4_flagTrue : (true = true)) => _v3_equalProof) (fun
    (_v5_proof : _v1_P) => rfl)))) ((fun (_v6_unequalProof : ((_v1_P → False) : Prop)) => (And.intro (fun (_v7_flagTrue : (false =
    true)) => (@False.elim _v1_P (rdpc.MatrixMultiplicationExponent.FiniteData.natSucc_ne_zero
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (@Eq.ndrec Bool false (fun (_v8_replacement : Bool) =>
    ((XMLPrimitives.ifThenElse _v8_replacement (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) rfl true _v7_flagTrue)))) (fun (_v9_proof : _v1_P) => (@False.elim
    (false = true) (_v6_unequalProof _v9_proof)))))))

theorem monomialEqual_spec (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_left : (Monomial _v1_n)) (_v3_right :
    (Monomial _v1_n)) : (And ((((monomialEqual _v1_n _v2_left _v3_right) = true) → ((∀ (_v4_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_n)), ((_v2_left _v4_index) = (_v3_right _v4_index))) : Prop)) : Prop)
    ((((∀ (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_n)), ((_v2_left _v5_index) = (_v3_right _v5_index)))
    : Prop) → ((monomialEqual _v1_n _v2_left _v3_right) = true)) : Prop)) :=
  (monomialDecisionFlag_spec ((∀ (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_n)), ((_v2_left _v6_index) =
    (_v3_right _v6_index))) : Prop) (monomialDecision _v1_n _v2_left _v3_right))

theorem mul_comm (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (Polynomial _v1_F _v3_n)) (_v5_right : (Polynomial _v1_F _v3_n))
    : (PolynomialEq _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_left _v5_right) (mul _v1_F _v2_ring _v3_n _v5_right
    _v4_left)) :=
  (fun (_v6_exponents : (Monomial _v3_n)) => ((fun (_v9_pairContribution : (∀ (_v7_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))), (∀ (_v8_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))), _v1_F))) => (fun
    (_v12_swappedContribution : (∀ (_v10_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v5_right))), (∀ (_v11_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))),
    _v1_F))) => (fun (_v15_entryAgreement : ((∀ (_v13_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v4_left))), ((∀ (_v14_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v5_right))), ((_v9_pairContribution _v13_leftTerm _v14_rightTerm) = (_v12_swappedContribution _v14_rightTerm _v13_leftTerm)))
    : Prop)) : Prop)) => (fun (_v17_coefficientOfProduct : ((coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_left
    _v5_right) _v6_exponents) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n
    _v4_left) (fun (_v16_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_right) (_v9_pairContribution
    _v16_leftTerm)))))) => (fun (_v19_coefficientOfSwappedProduct : ((coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n
    _v5_right _v4_left) _v6_exponents) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F
    _v3_n _v5_right) (fun (_v18_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left)
    (_v12_swappedContribution _v18_rightTerm)))))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_n _v5_right) (fun (_v20_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v5_right))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n
    _v4_left) (_v12_swappedContribution _v20_rightTerm)))) (fun (_v21_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F
    _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_left _v5_right) _v6_exponents) _v21_replacement)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (fun (_v22_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_right) (_v9_pairContribution
    _v22_leftTerm)))) (fun (_v23_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n
    _v4_left _v5_right) _v6_exponents) _v23_replacement)) _v17_coefficientOfProduct
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_right) (fun (_v24_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (_v12_swappedContribution
    _v24_rightTerm)))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n
    _v5_right) (fun (_v25_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (fun (_v26_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => (_v9_pairContribution _v26_leftTerm
    _v25_rightTerm))))) (fun (_v27_replacement : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_n _v4_left) (fun (_v28_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v4_left))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n
    _v5_right) (_v9_pairContribution _v28_leftTerm)))) _v27_replacement))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_swap _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (termCount _v1_F
    _v3_n _v5_right) _v9_pairContribution) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F
    _v3_n _v5_right) (fun (_v29_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left)
    (_v12_swappedContribution _v29_rightTerm)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    (termCount _v1_F _v3_n _v5_right) (fun (_v30_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_n _v5_right))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left)
    (fun (_v31_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) =>
    (_v9_pairContribution _v31_leftTerm _v30_rightTerm)))) (fun (_v32_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (_v12_swappedContribution
    _v32_rightTerm))) (fun (_v33_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left) (fun
    (_v34_leftTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => (_v9_pairContribution
    _v34_leftTerm _v33_rightTerm)) (_v12_swappedContribution _v33_rightTerm) (fun (_v35_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => (_v15_entryAgreement _v35_leftTerm
    _v33_rightTerm))))))) (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v5_right _v4_left) _v6_exponents)
    (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v5_right _v4_left) _v6_exponents) (fun
    (_v36_replacement : _v1_F) => (@Eq _v1_F _v36_replacement (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n
    _v5_right _v4_left) _v6_exponents))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F
    _v3_n _v5_right) (fun (_v37_rightTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_left)
    (_v12_swappedContribution _v37_rightTerm)))) _v19_coefficientOfSwappedProduct))))))) (fun (_v38_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => (fun (_v39_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v38_leftTerm) ((termPowers _v1_F _v3_n _v5_right)
    _v39_rightTerm)) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v4_left) _v38_leftTerm) ((termCoefficients _v1_F _v3_n _v5_right) _v39_rightTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun (_v40_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) => (fun (_v41_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_right) _v40_rightTerm) ((termPowers _v1_F _v3_n _v4_left)
    _v41_leftTerm)) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v5_right) _v40_rightTerm) ((termCoefficients _v1_F _v3_n _v4_left) _v41_leftTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun (_v42_leftTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_left))) => (fun (_v43_rightTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_right))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_left) _v42_leftTerm)
    ((termCoefficients _v1_F _v3_n _v5_right) _v43_rightTerm)) (fun (_v44_replacement : _v1_F) => ((XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm) ((termPowers _v1_F _v3_n _v5_right)
    _v43_rightTerm)) _v6_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v4_left) _v42_leftTerm) ((termCoefficients _v1_F _v3_n _v5_right) _v43_rightTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm) ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm))
    _v6_exponents) _v44_replacement (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (@Eq.ndrec Bool
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm) ((termPowers _v1_F _v3_n _v5_right)
    _v43_rightTerm)) _v6_exponents) (fun (_v45_replacement : Bool) => ((XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial
    _v3_n ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm) ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm)) _v6_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_left) _v42_leftTerm)
    ((termCoefficients _v1_F _v3_n _v5_right) _v43_rightTerm)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)) = (XMLPrimitives.ifThenElse _v45_replacement (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_left) _v42_leftTerm) ((termCoefficients _v1_F _v3_n _v5_right) _v43_rightTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl (monomialEqual _v3_n (addMonomial _v3_n
    ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm) ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm)) _v6_exponents)
    (xmlSumRec% ((fun (_v61_decision : (xmlCoproduct% (((∀ (_v59_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_n)), (((addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm) ((termPowers _v1_F _v3_n _v5_right)
    _v43_rightTerm)) _v59_coordinate) = (_v6_exponents _v59_coordinate))) : Prop)) (((((∀ (_v60_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)), (((addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left)
    _v42_leftTerm) ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm)) _v60_coordinate) = (_v6_exponents _v60_coordinate))) :
    Prop) → False) : Prop)))) => ((monomialDecisionFlag ((∀ (_v62_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_n)), (((addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm) ((termPowers _v1_F _v3_n _v5_right)
    _v43_rightTerm)) _v62_coordinate) = (_v6_exponents _v62_coordinate))) : Prop) _v61_decision) = (monomialEqual _v3_n
    (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm) ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm))
    _v6_exponents)))) ((monomialDecision _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm) ((termPowers
    _v1_F _v3_n _v5_right) _v43_rightTerm)) _v6_exponents)) ((fun (_v47_samePowers : ((∀ (_v46_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)), (((addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left)
    _v42_leftTerm) ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm)) _v46_coordinate) = (_v6_exponents _v46_coordinate))) :
    Prop)) => (@Eq.ndrec Bool (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm)
    ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm)) _v6_exponents) (fun (_v48_replacement : Bool) => (@Eq Bool _v48_replacement
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm) ((termPowers _v1_F _v3_n _v4_left)
    _v42_leftTerm)) _v6_exponents))) rfl true ((And.right (monomialEqual_spec _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n
    _v5_right) _v43_rightTerm) ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm)) _v6_exponents)) (fun (_v49_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    ((addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm) ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm))
    _v49_coordinate) (fun (_v50_replacement : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm)
    ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm)) _v49_coordinate) _v50_replacement))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm) _v49_coordinate)
    (((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm) _v49_coordinate)) (_v6_exponents _v49_coordinate) (_v47_samePowers
    _v49_coordinate))))))) ((fun (_v52_differentPowers : ((((∀ (_v51_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)), (((addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_left)
    _v42_leftTerm) ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm)) _v51_coordinate) = (_v6_exponents _v51_coordinate))) :
    Prop) → False) : Prop)) => (@Eq.ndrec Bool (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_right)
    _v43_rightTerm) ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm)) _v6_exponents) (fun (_v53_replacement : Bool) => (@Eq Bool
    _v53_replacement (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm) ((termPowers
    _v1_F _v3_n _v4_left) _v42_leftTerm)) _v6_exponents))) rfl false (monomialDecisionFlag_false ((∀ (_v54_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)), (((addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_right)
    _v43_rightTerm) ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm)) _v54_coordinate) = (_v6_exponents _v54_coordinate))) :
    Prop) (monomialDecision _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm) ((termPowers _v1_F _v3_n
    _v4_left) _v42_leftTerm)) _v6_exponents) (fun (_v56_swappedPowers : ((∀ (_v55_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)), (((addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_right)
    _v43_rightTerm) ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm)) _v55_coordinate) = (_v6_exponents _v55_coordinate))) :
    Prop)) => (_v52_differentPowers (fun (_v57_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_right)
    _v43_rightTerm) ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm)) _v57_coordinate) (fun (_v58_replacement :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((addMonomial _v3_n
    ((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm) ((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm)) _v57_coordinate)
    _v58_replacement)) (rdpc.MatrixMultiplicationExponent.FiniteData.add_comm (((termPowers _v1_F _v3_n _v4_left) _v42_leftTerm)
    _v57_coordinate) (((termPowers _v1_F _v3_n _v5_right) _v43_rightTerm) _v57_coordinate)) (_v6_exponents _v57_coordinate)
    (_v56_swappedPowers _v57_coordinate))))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_right) _v43_rightTerm) ((termCoefficients _v1_F _v3_n _v4_left) _v42_leftTerm))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_left)
    _v42_leftTerm) ((termCoefficients _v1_F _v3_n _v5_right) _v43_rightTerm))))) (coefficient_mul _v1_F _v2_ring _v3_n _v4_left
    _v5_right _v6_exponents) (coefficient_mul _v1_F _v2_ring _v3_n _v5_right _v4_left _v6_exponents)))

def removeDegree (_v1_fixed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_target :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : rdpc.MatrixMultiplicationExponent.FiniteData.Nat :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_size : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (∀ (_v4_argument : rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) (fun
    (_v5_large : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => _v5_large) (fun (_v6_small :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v8_previous : (∀ (_v7_argument :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat), rdpc.MatrixMultiplicationExponent.FiniteData.Nat)) => (fun (_v9_large :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (_v8_previous (rdpc.MatrixMultiplicationExponent.FiniteData.pred
    _v9_large))))) _v1_fixed) _v2_target)

theorem removeDegree_add (_v1_fixed : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_remaining :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) : ((removeDegree _v1_fixed (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v1_fixed _v2_remaining)) = _v2_remaining) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v3_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((removeDegree _v3_degree (rdpc.MatrixMultiplicationExponent.FiniteData.add _v3_degree _v2_remaining)) = _v2_remaining))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_remaining) (fun (_v4_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v2_remaining)
    _v4_endpoint)) rfl _v2_remaining (rdpc.MatrixMultiplicationExponent.FiniteData.zero_add _v2_remaining)) (fun (_v5_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v6_previous : ((removeDegree _v5_degree
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_degree _v2_remaining)) = _v2_remaining)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (removeDegree _v5_degree (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_degree _v2_remaining)) (fun (_v7_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (removeDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) _v2_remaining)) _v7_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree)
    _v2_remaining) (fun (_v8_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (removeDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) (rdpc.MatrixMultiplicationExponent.FiniteData.add (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v5_degree) _v2_remaining)) (removeDegree (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v5_degree) _v8_endpoint)))
    rfl (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_degree
    _v2_remaining)) (rdpc.MatrixMultiplicationExponent.FiniteData.succ_add _v5_degree _v2_remaining)) _v2_remaining
    _v6_previous))) _v1_fixed)

def residualMonomial (_v1_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_fixed : (Monomial _v1_variables))
    (_v3_target : (Monomial _v1_variables)) : (Monomial _v1_variables) :=
  (fun (_v4_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_variables)) => (removeDegree (_v2_fixed _v4_index) (_v3_target _v4_index)))

theorem monomial_shift_matches (_v1_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_fixed : (Monomial
    _v1_variables)) (_v3_variablePart : (Monomial _v1_variables)) (_v4_target : (Monomial _v1_variables)) : ((monomialEqual
    _v1_variables (addMonomial _v1_variables _v2_fixed _v3_variablePart) _v4_target) = (XMLPrimitives.ifThenElse (monomialEqual
    _v1_variables (addMonomial _v1_variables _v2_fixed (residualMonomial _v1_variables _v2_fixed _v4_target)) _v4_target)
    (monomialEqual _v1_variables _v3_variablePart (residualMonomial _v1_variables _v2_fixed _v4_target)) false)) :=
  ((@Bool.rec (fun (_v5_test : Bool) => (((((_v5_test = true) → ((XMLPrimitives.ifThenElse (monomialEqual _v1_variables
    (addMonomial _v1_variables _v2_fixed (residualMonomial _v1_variables _v2_fixed _v4_target)) _v4_target) (monomialEqual
    _v1_variables _v3_variablePart (residualMonomial _v1_variables _v2_fixed _v4_target)) false) = true)) : Prop) →
    ((((((XMLPrimitives.ifThenElse (monomialEqual _v1_variables (addMonomial _v1_variables _v2_fixed (residualMonomial
    _v1_variables _v2_fixed _v4_target)) _v4_target) (monomialEqual _v1_variables _v3_variablePart (residualMonomial _v1_variables
    _v2_fixed _v4_target)) false) = true) → (_v5_test = true)) : Prop) → (_v5_test = (XMLPrimitives.ifThenElse (monomialEqual
    _v1_variables (addMonomial _v1_variables _v2_fixed (residualMonomial _v1_variables _v2_fixed _v4_target)) _v4_target)
    (monomialEqual _v1_variables _v3_variablePart (residualMonomial _v1_variables _v2_fixed _v4_target)) false))) : Prop)) :
    Prop)) (@Bool.rec (fun (_v6_test : Bool) => (((((false = true) → (_v6_test = true)) : Prop) → (((((_v6_test = true) → (false =
    true)) : Prop) → (false = _v6_test)) : Prop)) : Prop)) (fun (_v7_forward : (((false = true) → (false = true)) : Prop)) => (fun
    (_v8_backward : (((false = true) → (false = true)) : Prop)) => rfl)) (fun (_v9_forward : (((false = true) → (true = true)) :
    Prop)) => (fun (_v10_backward : (((true = true) → (false = true)) : Prop)) => (@False.elim (false = true) (@Eq.ndrec Bool
    false (fun (_v11_endpoint : Bool) => (XMLPrimitives.ifThenElse _v11_endpoint False True)) True.intro true (_v10_backward
    rfl))))) (XMLPrimitives.ifThenElse (monomialEqual _v1_variables (addMonomial _v1_variables _v2_fixed (residualMonomial
    _v1_variables _v2_fixed _v4_target)) _v4_target) (monomialEqual _v1_variables _v3_variablePart (residualMonomial _v1_variables
    _v2_fixed _v4_target)) false)) (@Bool.rec (fun (_v12_test : Bool) => (((((true = true) → (_v12_test = true)) : Prop) →
    (((((_v12_test = true) → (true = true)) : Prop) → (true = _v12_test)) : Prop)) : Prop)) (fun (_v13_forward : (((true = true) →
    (false = true)) : Prop)) => (fun (_v14_backward : (((false = true) → (true = true)) : Prop)) => (@False.elim (true = false)
    (@Eq.ndrec Bool false (fun (_v15_endpoint : Bool) => (XMLPrimitives.ifThenElse _v15_endpoint False True)) True.intro true
    (_v13_forward rfl))))) (fun (_v16_forward : (((true = true) → (true = true)) : Prop)) => (fun (_v17_backward : (((true = true)
    → (true = true)) : Prop)) => rfl)) (XMLPrimitives.ifThenElse (monomialEqual _v1_variables (addMonomial _v1_variables _v2_fixed
    (residualMonomial _v1_variables _v2_fixed _v4_target)) _v4_target) (monomialEqual _v1_variables _v3_variablePart
    (residualMonomial _v1_variables _v2_fixed _v4_target)) false)) (monomialEqual _v1_variables (addMonomial _v1_variables
    _v2_fixed _v3_variablePart) _v4_target)) (fun (_v18_matches : ((monomialEqual _v1_variables (addMonomial _v1_variables
    _v2_fixed _v3_variablePart) _v4_target) = true)) => (@Eq.ndrec Bool true (fun (_v19_endpoint : Bool) =>
    ((XMLPrimitives.ifThenElse _v19_endpoint (monomialEqual _v1_variables _v3_variablePart (residualMonomial _v1_variables
    _v2_fixed _v4_target)) false) = true)) (@Eq.ndrec Bool true (fun (_v20_endpoint : Bool) => ((XMLPrimitives.ifThenElse true
    _v20_endpoint false) = true)) rfl (monomialEqual _v1_variables _v3_variablePart (residualMonomial _v1_variables _v2_fixed
    _v4_target)) (@Eq.ndrec Bool (monomialEqual _v1_variables _v3_variablePart (residualMonomial _v1_variables _v2_fixed
    _v4_target)) (fun (_v21_endpoint : Bool) => (@Eq Bool _v21_endpoint (monomialEqual _v1_variables _v3_variablePart
    (residualMonomial _v1_variables _v2_fixed _v4_target)))) rfl true ((And.right (monomialEqual_spec _v1_variables
    _v3_variablePart (residualMonomial _v1_variables _v2_fixed _v4_target))) (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_variables)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_fixed _v22_index)
    (_v3_variablePart _v22_index)) (fun (_v23_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((_v3_variablePart
    _v22_index) = (removeDegree (_v2_fixed _v22_index) _v23_endpoint))) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (removeDegree (_v2_fixed _v22_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_fixed _v22_index) (_v3_variablePart _v22_index))) (fun (_v24_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v24_endpoint
    (removeDegree (_v2_fixed _v22_index) (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_fixed _v22_index)
    (_v3_variablePart _v22_index))))) rfl (_v3_variablePart _v22_index) (removeDegree_add (_v2_fixed _v22_index) (_v3_variablePart
    _v22_index))) (_v4_target _v22_index) (((And.left (monomialEqual_spec _v1_variables (addMonomial _v1_variables _v2_fixed
    _v3_variablePart) _v4_target)) _v18_matches) _v22_index)))))) (monomialEqual _v1_variables (addMonomial _v1_variables
    _v2_fixed (residualMonomial _v1_variables _v2_fixed _v4_target)) _v4_target) (@Eq.ndrec Bool (monomialEqual _v1_variables
    (addMonomial _v1_variables _v2_fixed (residualMonomial _v1_variables _v2_fixed _v4_target)) _v4_target) (fun (_v25_endpoint :
    Bool) => (@Eq Bool _v25_endpoint (monomialEqual _v1_variables (addMonomial _v1_variables _v2_fixed (residualMonomial
    _v1_variables _v2_fixed _v4_target)) _v4_target))) rfl true ((And.right (monomialEqual_spec _v1_variables (addMonomial
    _v1_variables _v2_fixed (residualMonomial _v1_variables _v2_fixed _v4_target)) _v4_target)) (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_variables)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v3_variablePart _v26_index) (fun (_v27_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_fixed _v26_index)
    _v27_endpoint) = (_v4_target _v26_index))) (((And.left (monomialEqual_spec _v1_variables (addMonomial _v1_variables _v2_fixed
    _v3_variablePart) _v4_target)) _v18_matches) _v26_index) ((residualMonomial _v1_variables _v2_fixed _v4_target) _v26_index)
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_fixed
    _v26_index) (_v3_variablePart _v26_index)) (fun (_v28_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v3_variablePart _v26_index) (removeDegree (_v2_fixed _v26_index)
    _v28_endpoint))) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (removeDegree (_v2_fixed _v26_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_fixed _v26_index) (_v3_variablePart _v26_index))) (fun (_v29_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v29_endpoint
    (removeDegree (_v2_fixed _v26_index) (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_fixed _v26_index)
    (_v3_variablePart _v26_index))))) rfl (_v3_variablePart _v26_index) (removeDegree_add (_v2_fixed _v26_index) (_v3_variablePart
    _v26_index))) (_v4_target _v26_index) (((And.left (monomialEqual_spec _v1_variables (addMonomial _v1_variables _v2_fixed
    _v3_variablePart) _v4_target)) _v18_matches) _v26_index)))))))) (fun (_v30_bothMatch : ((XMLPrimitives.ifThenElse
    (monomialEqual _v1_variables (addMonomial _v1_variables _v2_fixed (residualMonomial _v1_variables _v2_fixed _v4_target))
    _v4_target) (monomialEqual _v1_variables _v3_variablePart (residualMonomial _v1_variables _v2_fixed _v4_target)) false) =
    true)) => ((And.right (monomialEqual_spec _v1_variables (addMonomial _v1_variables _v2_fixed _v3_variablePart) _v4_target))
    (fun (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_variables)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_fixed _v31_index)
    ((residualMonomial _v1_variables _v2_fixed _v4_target) _v31_index)) (fun (_v32_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_fixed _v31_index) (_v3_variablePart _v31_index)) _v32_endpoint))
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v3_variablePart _v31_index) (fun (_v33_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_fixed _v31_index) (_v3_variablePart _v31_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v2_fixed _v31_index) _v33_endpoint))) rfl ((residualMonomial _v1_variables
    _v2_fixed _v4_target) _v31_index) (((And.left (monomialEqual_spec _v1_variables _v3_variablePart (residualMonomial
    _v1_variables _v2_fixed _v4_target))) ((@Bool.rec (fun (_v34_test : Bool) => ((((XMLPrimitives.ifThenElse _v34_test
    (monomialEqual _v1_variables _v3_variablePart (residualMonomial _v1_variables _v2_fixed _v4_target)) false) = true) →
    ((monomialEqual _v1_variables _v3_variablePart (residualMonomial _v1_variables _v2_fixed _v4_target)) = true)) : Prop)) (fun
    (_v35_both : (false = true)) => (@False.elim ((monomialEqual _v1_variables _v3_variablePart (residualMonomial _v1_variables
    _v2_fixed _v4_target)) = true) (@Eq.ndrec Bool false (fun (_v36_endpoint : Bool) => (XMLPrimitives.ifThenElse _v36_endpoint
    False True)) True.intro true _v35_both))) (fun (_v37_both : ((XMLPrimitives.ifThenElse true (monomialEqual _v1_variables
    _v3_variablePart (residualMonomial _v1_variables _v2_fixed _v4_target)) false) = true)) => _v37_both) (monomialEqual
    _v1_variables (addMonomial _v1_variables _v2_fixed (residualMonomial _v1_variables _v2_fixed _v4_target)) _v4_target))
    _v30_bothMatch)) _v31_index)) (_v4_target _v31_index) (((And.left (monomialEqual_spec _v1_variables (addMonomial _v1_variables
    _v2_fixed (residualMonomial _v1_variables _v2_fixed _v4_target)) _v4_target)) ((@Bool.rec (fun (_v38_test : Bool) =>
    ((((XMLPrimitives.ifThenElse _v38_test (monomialEqual _v1_variables _v3_variablePart (residualMonomial _v1_variables _v2_fixed
    _v4_target)) false) = true) → (_v38_test = true)) : Prop)) (fun (_v39_both : (false = true)) => (@False.elim (false = true)
    (@Eq.ndrec Bool false (fun (_v40_endpoint : Bool) => (XMLPrimitives.ifThenElse _v40_endpoint False True)) True.intro true
    _v39_both))) (fun (_v41_both : ((XMLPrimitives.ifThenElse true (monomialEqual _v1_variables _v3_variablePart (residualMonomial
    _v1_variables _v2_fixed _v4_target)) false) = true)) => rfl) (monomialEqual _v1_variables (addMonomial _v1_variables _v2_fixed
    (residualMonomial _v1_variables _v2_fixed _v4_target)) _v4_target)) _v30_bothMatch)) _v31_index))))))

theorem sum_masked_scalars (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_common : Bool) (_v4_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_tests :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array Bool _v4_count)) (_v6_scalar : _v1_F) (_v7_values :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F _v4_count)) : ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v4_count (fun (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) =>
    (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse _v3_common (_v5_tests _v8_index) false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar (_v7_values _v8_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) = (XMLPrimitives.ifThenElse _v3_common
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_count (fun (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (XMLPrimitives.ifThenElse (_v5_tests _v9_index) (_v7_values
    _v9_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) :=
  (@Bool.rec (fun (_v10_test : Bool) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_count (fun
    (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (XMLPrimitives.ifThenElse
    (XMLPrimitives.ifThenElse _v10_test (_v5_tests _v11_index) false) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar (_v7_values _v11_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) =
    (XMLPrimitives.ifThenElse _v10_test (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_count (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (XMLPrimitives.ifThenElse (_v5_tests _v12_index) (_v7_values
    _v12_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_const_zero _v1_F _v2_ring _v4_count) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_count (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar (XMLPrimitives.ifThenElse (_v5_tests _v13_index) (_v7_values _v13_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_count (fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (XMLPrimitives.ifThenElse (_v5_tests _v15_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar (_v7_values _v15_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) _v14_endpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v4_count (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (XMLPrimitives.ifThenElse (_v5_tests _v16_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar (_v7_values _v16_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar (XMLPrimitives.ifThenElse (_v5_tests _v17_index) (_v7_values _v17_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (@Bool.rec (fun (_v19_test : Bool) =>
    ((XMLPrimitives.ifThenElse _v19_test (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar
    (_v7_values _v18_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar (XMLPrimitives.ifThenElse _v19_test (_v7_values
    _v18_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v20_endpoint : _v1_F) => (@Eq _v1_F
    _v20_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring _v6_scalar)) rfl (_v5_tests _v18_index))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_count (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (XMLPrimitives.ifThenElse (_v5_tests _v21_index) (_v7_values
    _v21_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_count (fun (_v22_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (XMLPrimitives.ifThenElse (_v5_tests _v22_index) (_v7_values
    _v22_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (fun (_v23_endpoint : _v1_F) => (@Eq
    _v1_F _v23_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v6_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_count (fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (XMLPrimitives.ifThenElse (_v5_tests _v24_index) (_v7_values
    _v24_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_count (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v6_scalar (XMLPrimitives.ifThenElse (_v5_tests _v25_index) (_v7_values _v25_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F _v2_ring _v4_count _v6_scalar (fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (XMLPrimitives.ifThenElse (_v5_tests _v26_index) (_v7_values
    _v26_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) _v3_common)

theorem coefficient_shift_row (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_fixed : (Monomial _v3_variables)) (_v5_scalar : _v1_F)
    (_v6_polynomial : (Polynomial _v1_F _v3_variables)) (_v7_target : (Monomial _v3_variables)) :
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v6_polynomial) (fun
    (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v6_polynomial))) =>
    (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial _v3_variables _v4_fixed ((termPowers _v1_F _v3_variables
    _v6_polynomial) _v8_index)) _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    ((termCoefficients _v1_F _v3_variables _v6_polynomial) _v8_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))) = (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial _v3_variables _v4_fixed (residualMonomial
    _v3_variables _v4_fixed _v7_target)) _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v5_scalar (coefficient _v1_F _v2_ring _v3_variables _v6_polynomial (residualMonomial _v3_variables _v4_fixed _v7_target)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables
    _v6_polynomial) (fun (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v6_polynomial))) => (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial
    _v3_variables _v4_fixed (residualMonomial _v3_variables _v4_fixed _v7_target)) _v7_target) (monomialEqual _v3_variables
    ((termPowers _v1_F _v3_variables _v6_polynomial) _v9_index) (residualMonomial _v3_variables _v4_fixed _v7_target)) false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar ((termCoefficients _v1_F _v3_variables
    _v6_polynomial) _v9_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun (_v10_endpoint :
    _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables
    _v6_polynomial) (fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v6_polynomial))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial _v3_variables _v4_fixed ((termPowers
    _v1_F _v3_variables _v6_polynomial) _v11_index)) _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_scalar ((termCoefficients _v1_F _v3_variables _v6_polynomial) _v11_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) _v10_endpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_variables _v6_polynomial) (fun
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v6_polynomial))) =>
    (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial _v3_variables _v4_fixed ((termPowers _v1_F _v3_variables
    _v6_polynomial) _v12_index)) _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    ((termCoefficients _v1_F _v3_variables _v6_polynomial) _v12_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) (fun (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v6_polynomial))) => (XMLPrimitives.ifThenElse (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial
    _v3_variables _v4_fixed (residualMonomial _v3_variables _v4_fixed _v7_target)) _v7_target) (monomialEqual _v3_variables
    ((termPowers _v1_F _v3_variables _v6_polynomial) _v13_index) (residualMonomial _v3_variables _v4_fixed _v7_target)) false)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar ((termCoefficients _v1_F _v3_variables
    _v6_polynomial) _v13_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v6_polynomial))) => (@Eq.ndrec Bool
    (monomialEqual _v3_variables (addMonomial _v3_variables _v4_fixed ((termPowers _v1_F _v3_variables _v6_polynomial)
    _v14_index)) _v7_target) (fun (_v15_endpoint : Bool) => ((XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial
    _v3_variables _v4_fixed ((termPowers _v1_F _v3_variables _v6_polynomial) _v14_index)) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar ((termCoefficients _v1_F _v3_variables
    _v6_polynomial) _v14_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) =
    (XMLPrimitives.ifThenElse _v15_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    ((termCoefficients _v1_F _v3_variables _v6_polynomial) _v14_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) rfl (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial _v3_variables _v4_fixed
    (residualMonomial _v3_variables _v4_fixed _v7_target)) _v7_target) (monomialEqual _v3_variables ((termPowers _v1_F
    _v3_variables _v6_polynomial) _v14_index) (residualMonomial _v3_variables _v4_fixed _v7_target)) false)
    (monomial_shift_matches _v3_variables _v4_fixed ((termPowers _v1_F _v3_variables _v6_polynomial) _v14_index) _v7_target))))
    (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial _v3_variables _v4_fixed (residualMonomial _v3_variables
    _v4_fixed _v7_target)) _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (coefficient
    _v1_F _v2_ring _v3_variables _v6_polynomial (residualMonomial _v3_variables _v4_fixed _v7_target)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (sum_masked_scalars _v1_F _v2_ring (monomialEqual
    _v3_variables (addMonomial _v3_variables _v4_fixed (residualMonomial _v3_variables _v4_fixed _v7_target)) _v7_target)
    (termCount _v1_F _v3_variables _v6_polynomial) (fun (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_variables _v6_polynomial))) => (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v6_polynomial)
    _v16_index) (residualMonomial _v3_variables _v4_fixed _v7_target))) _v5_scalar (termCoefficients _v1_F _v3_variables
    _v6_polynomial)))

theorem multiply_right_congr (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_multiplier : (Polynomial _v1_F _v3_variables))
    (_v5_left : (Polynomial _v1_F _v3_variables)) (_v6_right : (Polynomial _v1_F _v3_variables)) (_v7_agreement : (PolynomialEq
    _v1_F _v2_ring _v3_variables _v5_left _v6_right)) : (PolynomialEq _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring
    _v3_variables _v4_multiplier _v5_left) (mul _v1_F _v2_ring _v3_variables _v4_multiplier _v6_right)) :=
  (fun (_v8_target : (Monomial _v3_variables)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_variables _v4_multiplier) (fun (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_variables _v4_multiplier))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (termCount _v1_F _v3_variables _v6_right) (fun (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_variables _v6_right))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial _v3_variables
    ((termPowers _v1_F _v3_variables _v4_multiplier) _v9_index) ((termPowers _v1_F _v3_variables _v6_right) _v10_index))
    _v8_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables
    _v4_multiplier) _v9_index) ((termCoefficients _v1_F _v3_variables _v6_right) _v10_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (fun (_v11_endpoint : _v1_F) => (@Eq _v1_F
    (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_multiplier _v5_left) _v8_target)
    _v11_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F
    _v3_variables _v4_multiplier) (fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_variables _v4_multiplier))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F
    _v3_variables _v5_left) (fun (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v5_left))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial _v3_variables ((termPowers _v1_F
    _v3_variables _v4_multiplier) _v12_index) ((termPowers _v1_F _v3_variables _v5_left) _v13_index)) _v8_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_multiplier)
    _v12_index) ((termCoefficients _v1_F _v3_variables _v5_left) _v13_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F
    (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_multiplier _v5_left) _v8_target)
    _v14_endpoint)) (coefficient_mul _v1_F _v2_ring _v3_variables _v4_multiplier _v5_left _v8_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_multiplier) (fun
    (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_multiplier))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v6_right) (fun (_v16_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v6_right))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_variables (addMonomial _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v15_index)
    ((termPowers _v1_F _v3_variables _v6_right) _v16_index)) _v8_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_multiplier) _v15_index) ((termCoefficients _v1_F _v3_variables
    _v6_right) _v16_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_multiplier) (fun
    (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_multiplier))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v5_left) (fun (_v18_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v5_left))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_variables (addMonomial _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v17_index)
    ((termPowers _v1_F _v3_variables _v5_left) _v18_index)) _v8_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_variables _v4_multiplier) _v17_index) ((termCoefficients _v1_F _v3_variables _v5_left)
    _v18_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_multiplier))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v6_right) (fun (_v20_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v6_right))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_variables (addMonomial _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v19_index)
    ((termPowers _v1_F _v3_variables _v6_right) _v20_index)) _v8_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_multiplier) _v19_index) ((termCoefficients _v1_F _v3_variables
    _v6_right) _v20_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_multiplier))) => (@Eq.ndrec _v1_F
    (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial _v3_variables ((termPowers _v1_F _v3_variables
    _v4_multiplier) _v21_index) (residualMonomial _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index)
    _v8_target)) _v8_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_variables _v4_multiplier) _v21_index) (coefficient _v1_F _v2_ring _v3_variables _v6_right (residualMonomial _v3_variables
    ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index) _v8_target)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v22_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v5_left) (fun (_v23_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v5_left))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_variables (addMonomial _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index)
    ((termPowers _v1_F _v3_variables _v5_left) _v23_index)) _v8_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_variables _v4_multiplier) _v21_index) ((termCoefficients _v1_F _v3_variables _v5_left)
    _v23_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) _v22_endpoint)) (@Eq.ndrec _v1_F
    (coefficient _v1_F _v2_ring _v3_variables _v5_left (residualMonomial _v3_variables ((termPowers _v1_F _v3_variables
    _v4_multiplier) _v21_index) _v8_target)) (fun (_v24_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v5_left) (fun (_v25_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v5_left))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_variables (addMonomial _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index)
    ((termPowers _v1_F _v3_variables _v5_left) _v25_index)) _v8_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_variables _v4_multiplier) _v21_index) ((termCoefficients _v1_F _v3_variables _v5_left)
    _v25_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (XMLPrimitives.ifThenElse (monomialEqual
    _v3_variables (addMonomial _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index) (residualMonomial
    _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index) _v8_target)) _v8_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_multiplier)
    _v21_index) _v24_endpoint) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (coefficient_shift_row
    _v1_F _v2_ring _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index) ((termCoefficients _v1_F
    _v3_variables _v4_multiplier) _v21_index) _v5_left _v8_target) (coefficient _v1_F _v2_ring _v3_variables _v6_right
    (residualMonomial _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index) _v8_target)) (_v7_agreement
    (residualMonomial _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index) _v8_target)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v6_right) (fun (_v26_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v6_right))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_variables (addMonomial _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index)
    ((termPowers _v1_F _v3_variables _v6_right) _v26_index)) _v8_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_multiplier) _v21_index) ((termCoefficients _v1_F _v3_variables
    _v6_right) _v26_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v6_right) (fun (_v27_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v6_right))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_variables (addMonomial _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index)
    ((termPowers _v1_F _v3_variables _v6_right) _v27_index)) _v8_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_multiplier) _v21_index) ((termCoefficients _v1_F _v3_variables
    _v6_right) _v27_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun (_v28_endpoint : _v1_F)
    => (@Eq _v1_F _v28_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables
    _v6_right) (fun (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v6_right))) =>
    (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial _v3_variables ((termPowers _v1_F _v3_variables
    _v4_multiplier) _v21_index) ((termPowers _v1_F _v3_variables _v6_right) _v29_index)) _v8_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_multiplier)
    _v21_index) ((termCoefficients _v1_F _v3_variables _v6_right) _v29_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) rfl (XMLPrimitives.ifThenElse (monomialEqual
    _v3_variables (addMonomial _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index) (residualMonomial
    _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index) _v8_target)) _v8_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_multiplier)
    _v21_index) (coefficient _v1_F _v2_ring _v3_variables _v6_right (residualMonomial _v3_variables ((termPowers _v1_F
    _v3_variables _v4_multiplier) _v21_index) _v8_target))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (coefficient_shift_row _v1_F _v2_ring _v3_variables ((termPowers _v1_F _v3_variables _v4_multiplier) _v21_index)
    ((termCoefficients _v1_F _v3_variables _v4_multiplier) _v21_index) _v6_right _v8_target)))))) (coefficient _v1_F _v2_ring
    _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_multiplier _v6_right) _v8_target) (@Eq.ndrec _v1_F (coefficient _v1_F
    _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_multiplier _v6_right) _v8_target) (fun (_v30_endpoint : _v1_F) =>
    (@Eq _v1_F _v30_endpoint (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_multiplier _v6_right)
    _v8_target))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables
    _v4_multiplier) (fun (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v4_multiplier))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables
    _v6_right) (fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v6_right))) =>
    (XMLPrimitives.ifThenElse (monomialEqual _v3_variables (addMonomial _v3_variables ((termPowers _v1_F _v3_variables
    _v4_multiplier) _v31_index) ((termPowers _v1_F _v3_variables _v6_right) _v32_index)) _v8_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_multiplier)
    _v31_index) ((termCoefficients _v1_F _v3_variables _v6_right) _v32_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (coefficient_mul _v1_F _v2_ring _v3_variables
    _v4_multiplier _v6_right _v8_target))))

theorem mul_congr (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (Polynomial _v1_F _v3_n)) (_v5_leftPrime : (Polynomial _v1_F
    _v3_n)) (_v6_right : (Polynomial _v1_F _v3_n)) (_v7_rightPrime : (Polynomial _v1_F _v3_n)) (_v8_leftAgreement : (PolynomialEq
    _v1_F _v2_ring _v3_n _v4_left _v5_leftPrime)) (_v9_rightAgreement : (PolynomialEq _v1_F _v2_ring _v3_n _v6_right
    _v7_rightPrime)) : (PolynomialEq _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_left _v6_right) (mul _v1_F _v2_ring _v3_n
    _v5_leftPrime _v7_rightPrime)) :=
  (polynomialEq_trans _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_left _v6_right) (mul _v1_F _v2_ring _v3_n _v7_rightPrime
    _v5_leftPrime) (mul _v1_F _v2_ring _v3_n _v5_leftPrime _v7_rightPrime) (polynomialEq_trans _v1_F _v2_ring _v3_n (mul _v1_F
    _v2_ring _v3_n _v4_left _v6_right) (mul _v1_F _v2_ring _v3_n _v7_rightPrime _v4_left) (mul _v1_F _v2_ring _v3_n _v7_rightPrime
    _v5_leftPrime) (polynomialEq_trans _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_left _v6_right) (mul _v1_F _v2_ring
    _v3_n _v4_left _v7_rightPrime) (mul _v1_F _v2_ring _v3_n _v7_rightPrime _v4_left) (multiply_right_congr _v1_F _v2_ring _v3_n
    _v4_left _v6_right _v7_rightPrime _v9_rightAgreement) (mul_comm _v1_F _v2_ring _v3_n _v4_left _v7_rightPrime))
    (multiply_right_congr _v1_F _v2_ring _v3_n _v7_rightPrime _v4_left _v5_leftPrime _v8_leftAgreement)) (mul_comm _v1_F _v2_ring
    _v3_n _v7_rightPrime _v5_leftPrime))

theorem mul_zero (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_p : (Polynomial _v1_F _v3_n)) : (PolynomialEq _v1_F _v2_ring _v3_n (mul
    _v1_F _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring))) (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) :=
  (polynomialEq_symm _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (mul _v1_F _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (add_left_cancel _v1_F _v2_ring _v3_n (mul _v1_F
    _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (mul _v1_F _v2_ring
    _v3_n _v4_p (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (polynomialEq_trans _v1_F _v2_ring _v3_n (add _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring
    _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (mul _v1_F _v2_ring _v3_n _v4_p (constant _v1_F
    _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (add _v1_F _v2_ring _v3_n (mul _v1_F
    _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (mul _v1_F _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))) (add_zero _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (polynomialEq_trans _v1_F _v2_ring _v3_n (mul _v1_F
    _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (mul _v1_F _v2_ring _v3_n _v4_p (add _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (add _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n
    _v4_p (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (mul _v1_F
    _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))
    (polynomialEq_symm _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_p (add _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring
    _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (mul _v1_F _v2_ring _v3_n _v4_p (constant _v1_F
    _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (mul_congr _v1_F _v2_ring _v3_n _v4_p
    _v4_p (add _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)) (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (constant
    _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (polynomialEq_refl _v1_F _v2_ring
    _v3_n _v4_p) (add_zero _v1_F _v2_ring _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (mul_add _v1_F _v2_ring _v3_n _v4_p (constant _v1_F
    _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))))

theorem coefficient_scalar_product (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_polynomial : (Polynomial _v1_F _v3_variables))
    (_v5_scalar : _v1_F) (_v6_target : (Monomial _v3_variables)) : ((coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring
    _v3_variables _v4_polynomial (constant _v1_F _v2_ring _v3_variables _v5_scalar)) _v6_target) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (coefficient _v1_F _v2_ring _v3_variables
    _v4_polynomial _v6_target))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables
    _v4_polynomial) (fun (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v4_polynomial))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (XMLPrimitives.ifThenElse
    (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v7_index) _v6_target) ((termCoefficients _v1_F
    _v3_variables _v4_polynomial) _v7_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (fun
    (_v8_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables
    _v4_polynomial (constant _v1_F _v2_ring _v3_variables _v5_scalar)) _v6_target) _v8_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_polynomial) (fun
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (XMLPrimitives.ifThenElse (monomialEqual _v3_variables
    ((termPowers _v1_F _v3_variables _v4_polynomial) _v9_index) _v6_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial) _v9_index) _v5_scalar)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)))) (fun (_v10_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring
    _v3_variables _v4_polynomial (constant _v1_F _v2_ring _v3_variables _v5_scalar)) _v6_target) _v10_endpoint)) (coefficient_mul
    _v1_F _v2_ring _v3_variables _v4_polynomial (constant _v1_F _v2_ring _v3_variables _v5_scalar) _v6_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_polynomial) (fun
    (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (XMLPrimitives.ifThenElse (monomialEqual
    _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v11_index) _v6_target) ((termCoefficients _v1_F _v3_variables
    _v4_polynomial) _v11_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_polynomial) (fun
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (XMLPrimitives.ifThenElse (monomialEqual _v3_variables
    ((termPowers _v1_F _v3_variables _v4_polynomial) _v12_index) _v6_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial) _v12_index) _v5_scalar)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring))) (fun (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v4_polynomial))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (XMLPrimitives.ifThenElse
    (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v13_index) _v6_target) ((termCoefficients _v1_F
    _v3_variables _v4_polynomial) _v13_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun
    (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))) => (@Eq.ndrec
    _v1_F (XMLPrimitives.ifThenElse (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v14_index)
    _v6_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables
    _v4_polynomial) _v14_index) _v5_scalar) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun
    (_v15_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (XMLPrimitives.ifThenElse (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v14_index)
    _v6_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables
    _v4_polynomial) _v14_index) _v5_scalar) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v15_endpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (XMLPrimitives.ifThenElse (monomialEqual
    _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v14_index) _v6_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v14_index) _v5_scalar) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (XMLPrimitives.ifThenElse (monomialEqual
    _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v14_index) _v6_target) ((termCoefficients _v1_F _v3_variables
    _v4_polynomial) _v14_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (@Bool.rec (fun (_v16_test
    : Bool) => ((XMLPrimitives.ifThenElse _v16_test (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_variables _v4_polynomial) _v14_index) _v5_scalar)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v5_scalar (XMLPrimitives.ifThenElse _v16_test ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v14_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v17_endpoint : _v1_F) => (@Eq _v1_F
    _v17_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring _v5_scalar))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables
    _v4_polynomial) _v14_index) _v5_scalar) (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial)
    _v14_index) _v6_target)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (coefficient _v1_F
    _v2_ring _v3_variables _v4_polynomial _v6_target)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_scalar (coefficient _v1_F _v2_ring _v3_variables _v4_polynomial _v6_target)) (fun (_v18_endpoint : _v1_F) => (@Eq
    _v1_F _v18_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar (coefficient _v1_F _v2_ring
    _v3_variables _v4_polynomial _v6_target)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount
    _v1_F _v3_variables _v4_polynomial) (fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_variables _v4_polynomial))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_scalar
    (XMLPrimitives.ifThenElse (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v19_index)
    _v6_target) ((termCoefficients _v1_F _v3_variables _v4_polynomial) _v19_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_polynomial)
    _v5_scalar (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v4_polynomial))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial)
    _v20_index) _v6_target) ((termCoefficients _v1_F _v3_variables _v4_polynomial) _v20_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))

theorem monomialEqual_congr_left (_v1_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_first : (Monomial
    _v1_variables)) (_v3_second : (Monomial _v1_variables)) (_v4_target : (Monomial _v1_variables)) (_v6_agreement : ((∀
    (_v5_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_variables)), ((_v2_first _v5_coordinate) = (_v3_second
    _v5_coordinate))) : Prop)) : ((monomialEqual _v1_variables _v2_first _v4_target) = (monomialEqual _v1_variables _v3_second
    _v4_target)) :=
  ((@Bool.rec (fun (_v7_test : Bool) => (((((_v7_test = true) → ((monomialEqual _v1_variables _v3_second _v4_target) = true)) :
    Prop) → ((((((monomialEqual _v1_variables _v3_second _v4_target) = true) → (_v7_test = true)) : Prop) → (_v7_test =
    (monomialEqual _v1_variables _v3_second _v4_target))) : Prop)) : Prop)) (@Bool.rec (fun (_v8_test : Bool) => (((((false =
    true) → (_v8_test = true)) : Prop) → (((((_v8_test = true) → (false = true)) : Prop) → (false = _v8_test)) : Prop)) : Prop))
    (fun (_v9_forward : (((false = true) → (false = true)) : Prop)) => (fun (_v10_backward : (((false = true) → (false = true)) :
    Prop)) => rfl)) (fun (_v11_forward : (((false = true) → (true = true)) : Prop)) => (fun (_v12_backward : (((true = true) →
    (false = true)) : Prop)) => (@False.elim (false = true) (@Eq.ndrec Bool false (fun (_v13_endpoint : Bool) =>
    (XMLPrimitives.ifThenElse _v13_endpoint False True)) True.intro true (_v12_backward rfl))))) (monomialEqual _v1_variables
    _v3_second _v4_target)) (@Bool.rec (fun (_v14_test : Bool) => (((((true = true) → (_v14_test = true)) : Prop) → (((((_v14_test
    = true) → (true = true)) : Prop) → (true = _v14_test)) : Prop)) : Prop)) (fun (_v15_forward : (((true = true) → (false =
    true)) : Prop)) => (fun (_v16_backward : (((false = true) → (true = true)) : Prop)) => (@False.elim (true = false) (@Eq.ndrec
    Bool false (fun (_v17_endpoint : Bool) => (XMLPrimitives.ifThenElse _v17_endpoint False True)) True.intro true (_v15_forward
    rfl))))) (fun (_v18_forward : (((true = true) → (true = true)) : Prop)) => (fun (_v19_backward : (((true = true) → (true =
    true)) : Prop)) => rfl)) (monomialEqual _v1_variables _v3_second _v4_target)) (monomialEqual _v1_variables _v2_first
    _v4_target)) (fun (_v20_firstMatches : ((monomialEqual _v1_variables _v2_first _v4_target) = true)) => ((And.right
    (monomialEqual_spec _v1_variables _v3_second _v4_target)) (fun (_v21_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_variables)) => (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v2_first _v21_index) (fun (_v22_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v3_second
    _v21_index) _v22_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v2_first _v21_index) (fun
    (_v23_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat
    _v23_endpoint (_v2_first _v21_index))) rfl (_v3_second _v21_index) (_v6_agreement _v21_index)) (_v4_target _v21_index)
    (((And.left (monomialEqual_spec _v1_variables _v2_first _v4_target)) _v20_firstMatches) _v21_index))))) (fun
    (_v24_secondMatches : ((monomialEqual _v1_variables _v3_second _v4_target) = true)) => ((And.right (monomialEqual_spec
    _v1_variables _v2_first _v4_target)) (fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_variables)) =>
    (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v3_second _v25_index) (fun (_v26_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v2_first
    _v25_index) _v26_endpoint)) (_v6_agreement _v25_index) (_v4_target _v25_index) (((And.left (monomialEqual_spec _v1_variables
    _v3_second _v4_target)) _v24_secondMatches) _v25_index))))))

theorem mul_assoc (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_first : (Polynomial _v1_F _v3_n)) (_v5_second : (Polynomial _v1_F
    _v3_n)) (_v6_third : (Polynomial _v1_F _v3_n)) : (PolynomialEq _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n (mul _v1_F
    _v2_ring _v3_n _v4_first _v5_second) _v6_third) (mul _v1_F _v2_ring _v3_n _v4_first (mul _v1_F _v2_ring _v3_n _v5_second
    _v6_third))) :=
  (fun (_v7_target : (Monomial _v3_n)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (termCount _v1_F _v3_n _v4_first) (fun (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v4_first))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)) (fun
    (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount
    _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial
    _v3_n ((termPowers _v1_F _v3_n _v4_first) _v8_index) (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_second) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F
    _v3_n _v6_third))) _v9_index))) ((termPowers _v1_F _v3_n _v6_third) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v9_index))))) _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients
    _v1_F _v3_n _v4_first) _v8_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v5_second) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F
    _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third))) _v9_index))) ((termCoefficients _v1_F _v3_n _v6_third) (PSigma.snd
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F
    _v3_n _v6_third))) _v9_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (fun
    (_v10_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n
    _v4_first _v5_second) _v6_third) _v7_target) _v10_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second) (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v11_index) (addMonomial _v3_n ((termPowers _v1_F
    _v3_n _v5_second) _v12_index) ((termPowers _v1_F _v3_n _v6_third) _v13_index))) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v11_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_second) _v12_index)
    ((termCoefficients _v1_F _v3_n _v6_third) _v13_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))))))) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n (mul
    _v1_F _v2_ring _v3_n _v4_first _v5_second) _v6_third) _v7_target) _v14_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second) (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v15_index) ((termPowers _v1_F
    _v3_n _v5_second) _v16_index)) ((termPowers _v1_F _v3_n _v6_third) _v17_index)) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v15_index) ((termCoefficients _v1_F _v3_n _v5_second) _v16_index))
    ((termCoefficients _v1_F _v3_n _v6_third) _v17_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))))))) (fun (_v18_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n (mul
    _v1_F _v2_ring _v3_n _v4_first _v5_second) _v6_third) _v7_target) _v18_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v4_first) (termCount _v1_F _v3_n _v5_second)) (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v4_first) (termCount _v1_F _v3_n _v5_second)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (termCount _v1_F _v3_n _v6_third) (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v6_third))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n
    _v4_first) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n
    _v4_first) (termCount _v1_F _v3_n _v5_second))) _v19_index))) ((termPowers _v1_F _v3_n _v5_second) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v4_first) (termCount _v1_F _v3_n
    _v5_second))) _v19_index)))) ((termPowers _v1_F _v3_n _v6_third) _v20_index)) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v4_first) (termCount _v1_F _v3_n
    _v5_second))) _v19_index))) ((termCoefficients _v1_F _v3_n _v5_second) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v4_first) (termCount _v1_F _v3_n
    _v5_second))) _v19_index)))) ((termCoefficients _v1_F _v3_n _v6_third) _v20_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (fun (_v21_endpoint : _v1_F) => (@Eq _v1_F
    (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first _v5_second) _v6_third)
    _v7_target) _v21_endpoint)) (coefficient_mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first _v5_second) _v6_third
    _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun
    (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second) (fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v22_index) ((termPowers _v1_F
    _v3_n _v5_second) _v23_index)) ((termPowers _v1_F _v3_n _v6_third) _v24_index)) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v22_index) ((termCoefficients _v1_F _v3_n _v5_second) _v23_index))
    ((termCoefficients _v1_F _v3_n _v6_third) _v24_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.sum_flat_product_rows _v1_F _v2_ring (termCount
    _v1_F _v3_n _v4_first) (termCount _v1_F _v3_n _v5_second) (fun (_v25_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v4_first))) => (fun (_v26_second : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_n _v5_second))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third)
    (fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) =>
    (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first)
    _v25_first) ((termPowers _v1_F _v3_n _v5_second) _v26_second)) ((termPowers _v1_F _v3_n _v6_third) _v27_index)) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v25_first) ((termCoefficients _v1_F _v3_n _v5_second) _v26_second))
    ((termCoefficients _v1_F _v3_n _v6_third) _v27_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun
    (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second) (fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v28_index) (addMonomial _v3_n ((termPowers _v1_F
    _v3_n _v5_second) _v29_index) ((termPowers _v1_F _v3_n _v6_third) _v30_index))) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v28_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_second) _v29_index)
    ((termCoefficients _v1_F _v3_n _v6_third) _v30_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first)
    (fun (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second) (fun (_v32_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v31_index) ((termPowers _v1_F
    _v3_n _v5_second) _v32_index)) ((termPowers _v1_F _v3_n _v6_third) _v33_index)) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v31_index) ((termCoefficients _v1_F _v3_n _v5_second) _v32_index))
    ((termCoefficients _v1_F _v3_n _v6_third) _v33_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring))))))) (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second) (fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (fun (_v36_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v34_index) (addMonomial _v3_n ((termPowers _v1_F
    _v3_n _v5_second) _v35_index) ((termPowers _v1_F _v3_n _v6_third) _v36_index))) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v34_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_second) _v35_index)
    ((termCoefficients _v1_F _v3_n _v6_third) _v36_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring))))))) (fun (_v37_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second) (fun (_v38_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v37_index) ((termPowers _v1_F
    _v3_n _v5_second) _v38_index)) ((termPowers _v1_F _v3_n _v6_third) _v39_index)) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v37_index) ((termCoefficients _v1_F _v3_n _v5_second) _v38_index))
    ((termCoefficients _v1_F _v3_n _v6_third) _v39_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring))))) (fun (_v40_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v37_index) (addMonomial _v3_n ((termPowers _v1_F
    _v3_n _v5_second) _v40_index) ((termPowers _v1_F _v3_n _v6_third) _v41_index))) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v37_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_second) _v40_index)
    ((termCoefficients _v1_F _v3_n _v6_third) _v41_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring))))) (fun (_v42_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v37_index) ((termPowers _v1_F
    _v3_n _v5_second) _v42_index)) ((termPowers _v1_F _v3_n _v6_third) _v43_index)) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v37_index) ((termCoefficients _v1_F _v3_n _v5_second) _v42_index))
    ((termCoefficients _v1_F _v3_n _v6_third) _v43_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) =>
    (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v37_index) (addMonomial
    _v3_n ((termPowers _v1_F _v3_n _v5_second) _v42_index) ((termPowers _v1_F _v3_n _v6_third) _v44_index))) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v37_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_second) _v42_index)
    ((termCoefficients _v1_F _v3_n _v6_third) _v44_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring))) (fun (_v45_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) =>
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v37_index)
    ((termCoefficients _v1_F _v3_n _v5_second) _v42_index)) ((termCoefficients _v1_F _v3_n _v6_third) _v45_index)) (fun
    (_v46_endpoint : _v1_F) => ((XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial _v3_n (addMonomial _v3_n ((termPowers
    _v1_F _v3_n _v4_first) _v37_index) ((termPowers _v1_F _v3_n _v5_second) _v42_index)) ((termPowers _v1_F _v3_n _v6_third)
    _v45_index)) _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v37_index)
    ((termCoefficients _v1_F _v3_n _v5_second) _v42_index)) ((termCoefficients _v1_F _v3_n _v6_third) _v45_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) = (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v37_index) (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_second)
    _v42_index) ((termPowers _v1_F _v3_n _v6_third) _v45_index))) _v7_target) _v46_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (@Eq.ndrec Bool (monomialEqual _v3_n (addMonomial
    _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v37_index) ((termPowers _v1_F _v3_n _v5_second) _v42_index))
    ((termPowers _v1_F _v3_n _v6_third) _v45_index)) _v7_target) (fun (_v47_endpoint : Bool) => ((XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v37_index) ((termPowers _v1_F
    _v3_n _v5_second) _v42_index)) ((termPowers _v1_F _v3_n _v6_third) _v45_index)) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v37_index) ((termCoefficients _v1_F _v3_n _v5_second) _v42_index))
    ((termCoefficients _v1_F _v3_n _v6_third) _v45_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    = (XMLPrimitives.ifThenElse _v47_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v37_index)
    ((termCoefficients _v1_F _v3_n _v5_second) _v42_index)) ((termCoefficients _v1_F _v3_n _v6_third) _v45_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl (monomialEqual _v3_n (addMonomial _v3_n
    ((termPowers _v1_F _v3_n _v4_first) _v37_index) (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_second) _v42_index)
    ((termPowers _v1_F _v3_n _v6_third) _v45_index))) _v7_target) (monomialEqual_congr_left _v3_n (addMonomial _v3_n (addMonomial
    _v3_n ((termPowers _v1_F _v3_n _v4_first) _v37_index) ((termPowers _v1_F _v3_n _v5_second) _v42_index)) ((termPowers _v1_F
    _v3_n _v6_third) _v45_index)) (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v37_index) (addMonomial _v3_n
    ((termPowers _v1_F _v3_n _v5_second) _v42_index) ((termPowers _v1_F _v3_n _v6_third) _v45_index))) _v7_target (fun (_v48_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.FiniteData.add_assoc
    (((termPowers _v1_F _v3_n _v4_first) _v37_index) _v48_index) (((termPowers _v1_F _v3_n _v5_second) _v42_index) _v48_index)
    (((termPowers _v1_F _v3_n _v6_third) _v45_index) _v48_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v37_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_second) _v42_index) ((termCoefficients _v1_F _v3_n _v6_third) _v45_index)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first)
    _v37_index) ((termCoefficients _v1_F _v3_n _v5_second) _v42_index) ((termCoefficients _v1_F _v3_n _v6_third)
    _v45_index)))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first)
    (fun (_v49_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)) (fun (_v50_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_second) (termCount _v1_F _v3_n _v6_third)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial _v3_n
    ((termPowers _v1_F _v3_n _v4_first) _v49_index) (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_second) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F
    _v3_n _v6_third))) _v50_index))) ((termPowers _v1_F _v3_n _v6_third) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v50_index))))) _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_first) _v49_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_second) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v50_index))) ((termCoefficients _v1_F _v3_n _v6_third) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v50_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun (_v51_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second) (fun (_v52_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (fun (_v53_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v51_index) (addMonomial _v3_n ((termPowers _v1_F
    _v3_n _v5_second) _v52_index) ((termPowers _v1_F _v3_n _v6_third) _v53_index))) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v51_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_second) _v52_index)
    ((termCoefficients _v1_F _v3_n _v6_third) _v53_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring))))))) (fun (_v54_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)) (fun (_v55_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_second) (termCount _v1_F _v3_n _v6_third)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial _v3_n
    ((termPowers _v1_F _v3_n _v4_first) _v54_index) (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_second) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F
    _v3_n _v6_third))) _v55_index))) ((termPowers _v1_F _v3_n _v6_third) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v55_index))))) _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_first) _v54_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_second) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v55_index))) ((termCoefficients _v1_F _v3_n _v6_third) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v55_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (fun (_v56_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)) (fun (_v57_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_second) (termCount _v1_F _v3_n _v6_third)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial _v3_n
    ((termPowers _v1_F _v3_n _v4_first) _v56_index) (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_second) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F
    _v3_n _v6_third))) _v57_index))) ((termPowers _v1_F _v3_n _v6_third) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v57_index))))) _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_first) _v56_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_second) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v57_index))) ((termCoefficients _v1_F _v3_n _v6_third) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v57_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) (fun (_v58_endpoint :
    _v1_F) => (@Eq _v1_F _v58_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)) (fun
    (_v59_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount
    _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial
    _v3_n ((termPowers _v1_F _v3_n _v4_first) _v56_index) (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_second) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F
    _v3_n _v6_third))) _v59_index))) ((termPowers _v1_F _v3_n _v6_third) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v59_index))))) _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_first) _v56_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_second) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v59_index))) ((termCoefficients _v1_F _v3_n _v6_third) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v59_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_second) (fun (_v60_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_third) (fun (_v61_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v56_index) (addMonomial _v3_n ((termPowers _v1_F
    _v3_n _v5_second) _v60_index) ((termPowers _v1_F _v3_n _v6_third) _v61_index))) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v56_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_second) _v60_index)
    ((termCoefficients _v1_F _v3_n _v6_third) _v61_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.sum_flat_product_rows _v1_F _v2_ring (termCount
    _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third) (fun (_v62_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_second))) => (fun (_v63_third :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_third))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_first) _v56_index) (addMonomial _v3_n ((termPowers _v1_F
    _v3_n _v5_second) _v62_second) ((termPowers _v1_F _v3_n _v6_third) _v63_third))) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_first) _v56_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_second) _v62_second)
    ((termCoefficients _v1_F _v3_n _v6_third) _v63_third))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring))))))))) (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first (mul _v1_F _v2_ring _v3_n _v5_second
    _v6_third)) _v7_target) (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first (mul _v1_F
    _v2_ring _v3_n _v5_second _v6_third)) _v7_target) (fun (_v64_endpoint : _v1_F) => (@Eq _v1_F _v64_endpoint (coefficient _v1_F
    _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_first (mul _v1_F _v2_ring _v3_n _v5_second _v6_third)) _v7_target))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v4_first) (fun (_v65_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_first))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n _v6_third)) (fun (_v66_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_second) (termCount _v1_F _v3_n _v6_third)))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n (addMonomial _v3_n
    ((termPowers _v1_F _v3_n _v4_first) _v65_index) (addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_second) (PSigma.fst
    ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F
    _v3_n _v6_third))) _v66_index))) ((termPowers _v1_F _v3_n _v6_third) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v66_index))))) _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_first) _v65_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_second) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v66_index))) ((termCoefficients _v1_F _v3_n _v6_third) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_second) (termCount _v1_F _v3_n
    _v6_third))) _v66_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (coefficient_mul _v1_F
    _v2_ring _v3_n _v4_first (mul _v1_F _v2_ring _v3_n _v5_second _v6_third) _v7_target))))

theorem mul_interchange (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_a : (Polynomial _v1_F _v3_n)) (_v5_b : (Polynomial _v1_F _v3_n)) (_v6_c
    : (Polynomial _v1_F _v3_n)) (_v7_d : (Polynomial _v1_F _v3_n)) : (PolynomialEq _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n
    (mul _v1_F _v2_ring _v3_n _v4_a _v5_b) (mul _v1_F _v2_ring _v3_n _v6_c _v7_d)) (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring
    _v3_n _v4_a _v6_c) (mul _v1_F _v2_ring _v3_n _v5_b _v7_d))) :=
  (polynomialEq_trans _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_a _v5_b) (mul _v1_F _v2_ring
    _v3_n _v6_c _v7_d)) (mul _v1_F _v2_ring _v3_n _v4_a (mul _v1_F _v2_ring _v3_n _v6_c (mul _v1_F _v2_ring _v3_n _v5_b _v7_d)))
    (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_a _v6_c) (mul _v1_F _v2_ring _v3_n _v5_b _v7_d)) (polynomialEq_trans
    _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_a _v5_b) (mul _v1_F _v2_ring _v3_n _v6_c _v7_d))
    (mul _v1_F _v2_ring _v3_n _v4_a (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v6_c _v5_b) _v7_d)) (mul _v1_F _v2_ring
    _v3_n _v4_a (mul _v1_F _v2_ring _v3_n _v6_c (mul _v1_F _v2_ring _v3_n _v5_b _v7_d))) (polynomialEq_trans _v1_F _v2_ring _v3_n
    (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_a _v5_b) (mul _v1_F _v2_ring _v3_n _v6_c _v7_d)) (mul _v1_F _v2_ring
    _v3_n _v4_a (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v5_b _v6_c) _v7_d)) (mul _v1_F _v2_ring _v3_n _v4_a (mul
    _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v6_c _v5_b) _v7_d)) (polynomialEq_trans _v1_F _v2_ring _v3_n (mul _v1_F
    _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_a _v5_b) (mul _v1_F _v2_ring _v3_n _v6_c _v7_d)) (mul _v1_F _v2_ring _v3_n _v4_a
    (mul _v1_F _v2_ring _v3_n _v5_b (mul _v1_F _v2_ring _v3_n _v6_c _v7_d))) (mul _v1_F _v2_ring _v3_n _v4_a (mul _v1_F _v2_ring
    _v3_n (mul _v1_F _v2_ring _v3_n _v5_b _v6_c) _v7_d)) (mul_assoc _v1_F _v2_ring _v3_n _v4_a _v5_b (mul _v1_F _v2_ring _v3_n
    _v6_c _v7_d)) (mul_congr _v1_F _v2_ring _v3_n _v4_a _v4_a (mul _v1_F _v2_ring _v3_n _v5_b (mul _v1_F _v2_ring _v3_n _v6_c
    _v7_d)) (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v5_b _v6_c) _v7_d) (polynomialEq_refl _v1_F _v2_ring _v3_n _v4_a)
    (polynomialEq_symm _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v5_b _v6_c) _v7_d) (mul _v1_F
    _v2_ring _v3_n _v5_b (mul _v1_F _v2_ring _v3_n _v6_c _v7_d)) (mul_assoc _v1_F _v2_ring _v3_n _v5_b _v6_c _v7_d)))) (mul_congr
    _v1_F _v2_ring _v3_n _v4_a _v4_a (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v5_b _v6_c) _v7_d) (mul _v1_F _v2_ring
    _v3_n (mul _v1_F _v2_ring _v3_n _v6_c _v5_b) _v7_d) (polynomialEq_refl _v1_F _v2_ring _v3_n _v4_a) (mul_congr _v1_F _v2_ring
    _v3_n (mul _v1_F _v2_ring _v3_n _v5_b _v6_c) (mul _v1_F _v2_ring _v3_n _v6_c _v5_b) _v7_d _v7_d (mul_comm _v1_F _v2_ring _v3_n
    _v5_b _v6_c) (polynomialEq_refl _v1_F _v2_ring _v3_n _v7_d)))) (mul_congr _v1_F _v2_ring _v3_n _v4_a _v4_a (mul _v1_F _v2_ring
    _v3_n (mul _v1_F _v2_ring _v3_n _v6_c _v5_b) _v7_d) (mul _v1_F _v2_ring _v3_n _v6_c (mul _v1_F _v2_ring _v3_n _v5_b _v7_d))
    (polynomialEq_refl _v1_F _v2_ring _v3_n _v4_a) (mul_assoc _v1_F _v2_ring _v3_n _v6_c _v5_b _v7_d))) (polynomialEq_symm _v1_F
    _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_a _v6_c) (mul _v1_F _v2_ring _v3_n _v5_b _v7_d)) (mul
    _v1_F _v2_ring _v3_n _v4_a (mul _v1_F _v2_ring _v3_n _v6_c (mul _v1_F _v2_ring _v3_n _v5_b _v7_d))) (mul_assoc _v1_F _v2_ring
    _v3_n _v4_a _v6_c (mul _v1_F _v2_ring _v3_n _v5_b _v7_d))))

def substitute (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_m : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m) _v3_n)) (_v6_p : (Polynomial _v1_F _v3_n)) :
    (Polynomial _v1_F _v4_m) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_termWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v8_termValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v4_m) _v7_termWidth)), (Polynomial _v1_F _v4_m))) (fun (_v9_emptyTerms :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fromTerms _v1_F _v4_m
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v10_emptyIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (Monomial _v4_m) _v10_emptyIndex)) (fun (_v11_emptyIndex :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim _v1_F _v11_emptyIndex)))) (fun (_v12_previousWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v14_sumTail : (∀ (_v13_termValues :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m) _v12_previousWidth)), (Polynomial _v1_F _v4_m)))
    => (fun (_v15_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_previousWidth))) => (add _v1_F _v2_ring _v4_m (_v15_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_previousWidth)) (_v14_sumTail (fun (_v16_previousTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_previousWidth)) => (_v15_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_previousWidth _v16_previousTerm)))))))) (termCount _v1_F _v3_n
    _v6_p)) (fun (_v17_sourceTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_p))) =>
    ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v18_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v19_powers : (Monomial _v18_width)), (∀ (_v20_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m) _v18_width)), (∀ (_v21_accumulator : (Polynomial
    _v1_F _v4_m)), (Polynomial _v1_F _v4_m))))) (fun (_v22_emptyPowers : (Monomial
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v23_emptyImages :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v24_initialCoefficient : (Polynomial _v1_F _v4_m)) =>
    _v24_initialCoefficient))) (fun (_v25_priorWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v29_advanceVariables : (∀ (_v26_powers : (Monomial _v25_priorWidth)), (∀ (_v27_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m) _v25_priorWidth)), (∀ (_v28_accumulator :
    (Polynomial _v1_F _v4_m)), (Polynomial _v1_F _v4_m))))) => (fun (_v30_stagePowers : (Monomial
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_priorWidth))) => (fun (_v31_stageImages :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v25_priorWidth))) => (fun (_v32_stageAccumulator : (Polynomial _v1_F
    _v4_m)) => (_v29_advanceVariables (fun (_v33_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_priorWidth))
    => (_v30_stagePowers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_priorWidth _v33_coordinate))) (fun
    (_v34_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v25_priorWidth)) => (_v31_stageImages
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v25_priorWidth _v34_coordinate)))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v35_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (Polynomial _v1_F _v4_m)) _v32_stageAccumulator (fun (_v36_priorExponent
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v37_powered : (Polynomial _v1_F _v4_m)) => (mul _v1_F _v2_ring
    _v4_m (_v31_stageImages (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_priorWidth)) _v37_powered)))
    (_v30_stagePowers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v25_priorWidth))))))))) _v3_n) ((termPowers _v1_F
    _v3_n _v6_p) _v17_sourceTerm) _v5_images (constant _v1_F _v2_ring _v4_m ((termCoefficients _v1_F _v3_n _v6_p)
    _v17_sourceTerm)))))

def applyMonomial (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_sourceVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_targetVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v4_targetVariables) _v3_sourceVariables)) (_v6_exponents : (Monomial _v3_sourceVariables)) (_v7_initial :
    (Polynomial _v1_F _v4_targetVariables)) : (Polynomial _v1_F _v4_targetVariables) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v9_powers : (Monomial _v8_width)), (∀ (_v10_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial
    _v1_F _v4_targetVariables) _v8_width)), (∀ (_v11_accumulator : (Polynomial _v1_F _v4_targetVariables)), (Polynomial _v1_F
    _v4_targetVariables))))) (fun (_v12_emptyPowers : (Monomial rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun
    (_v13_emptyImages : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v14_initialCoefficient : (Polynomial _v1_F
    _v4_targetVariables)) => _v14_initialCoefficient))) (fun (_v15_priorWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v19_advanceVariables : (∀ (_v16_powers : (Monomial _v15_priorWidth)), (∀ (_v17_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables) _v15_priorWidth)), (∀
    (_v18_accumulator : (Polynomial _v1_F _v4_targetVariables)), (Polynomial _v1_F _v4_targetVariables))))) => (fun
    (_v20_stagePowers : (Monomial (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_priorWidth))) => (fun
    (_v21_stageImages : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v15_priorWidth))) => (fun (_v22_stageAccumulator : (Polynomial _v1_F
    _v4_targetVariables)) => (_v19_advanceVariables (fun (_v23_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v15_priorWidth)) => (_v20_stagePowers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_priorWidth
    _v23_coordinate))) (fun (_v24_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v15_priorWidth)) =>
    (_v21_stageImages (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v15_priorWidth _v24_coordinate)))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v25_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (Polynomial _v1_F _v4_targetVariables)) _v22_stageAccumulator (fun
    (_v26_priorExponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v27_powered : (Polynomial _v1_F
    _v4_targetVariables)) => (mul _v1_F _v2_ring _v4_targetVariables (_v21_stageImages
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_priorWidth)) _v27_powered))) (_v20_stagePowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v15_priorWidth))))))))) _v3_sourceVariables) _v6_exponents _v5_images
    _v7_initial)

def scaleByPowers (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_image : (Polynomial _v1_F _v3_variables)) (_v5_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_initial : (Polynomial _v1_F _v3_variables)) : (Polynomial _v1_F
    _v3_variables) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_exponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (Polynomial _v1_F _v3_variables)) _v6_initial (fun (_v8_priorExponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v9_powered : (Polynomial _v1_F _v3_variables)) => (mul _v1_F _v2_ring _v3_variables _v4_image _v9_powered)))
    _v5_degree)

theorem scale_inputs_congr (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_image : (Polynomial _v1_F _v3_variables))
    (_v5_otherImage : (Polynomial _v1_F _v3_variables)) (_v6_imageAgreement : (PolynomialEq _v1_F _v2_ring _v3_variables _v4_image
    _v5_otherImage)) (_v7_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_initial : (Polynomial _v1_F
    _v3_variables)) (_v9_otherInitial : (Polynomial _v1_F _v3_variables)) (_v10_initialsAgree : (PolynomialEq _v1_F _v2_ring
    _v3_variables _v8_initial _v9_otherInitial)) : (PolynomialEq _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring
    _v3_variables _v4_image _v7_degree _v8_initial) (scaleByPowers _v1_F _v2_ring _v3_variables _v5_otherImage _v7_degree
    _v9_otherInitial)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v11_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (PolynomialEq _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v11_degree _v8_initial)
    (scaleByPowers _v1_F _v2_ring _v3_variables _v5_otherImage _v11_degree _v9_otherInitial))) _v10_initialsAgree (fun
    (_v12_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_previous : (PolynomialEq _v1_F _v2_ring
    _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v12_degree _v8_initial) (scaleByPowers _v1_F _v2_ring
    _v3_variables _v5_otherImage _v12_degree _v9_otherInitial))) => (mul_congr _v1_F _v2_ring _v3_variables _v4_image
    _v5_otherImage (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v12_degree _v8_initial) (scaleByPowers _v1_F _v2_ring
    _v3_variables _v5_otherImage _v12_degree _v9_otherInitial) _v6_imageAgreement _v13_previous))) _v7_degree)

theorem applyMonomial_congr (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_sourceVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_targetVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v4_targetVariables) _v3_sourceVariables)) (_v6_otherImages :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables) _v3_sourceVariables))
    (_v8_imagesAgree : ((∀ (_v7_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceVariables)), (PolynomialEq
    _v1_F _v2_ring _v4_targetVariables (_v5_images _v7_variable) (_v6_otherImages _v7_variable))) : Prop)) (_v9_exponents :
    (Monomial _v3_sourceVariables)) (_v10_otherExponents : (Monomial _v3_sourceVariables)) (_v12_degreesAgree : ((∀
    (_v11_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceVariables)), ((_v9_exponents _v11_coordinate) =
    (_v10_otherExponents _v11_coordinate))) : Prop)) (_v13_initial : (Polynomial _v1_F _v4_targetVariables)) (_v14_otherInitial :
    (Polynomial _v1_F _v4_targetVariables)) (_v15_initialsAgree : (PolynomialEq _v1_F _v2_ring _v4_targetVariables _v13_initial
    _v14_otherInitial)) : (PolynomialEq _v1_F _v2_ring _v4_targetVariables (applyMonomial _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images _v9_exponents _v13_initial) (applyMonomial _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v6_otherImages _v10_otherExponents _v14_otherInitial)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v16_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v17_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables) _v16_width)),
    ((∀ (_v18_otherImages : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables)
    _v16_width)), ((∀ (_v20_imagesAgree : ((∀ (_v19_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_width)),
    (PolynomialEq _v1_F _v2_ring _v4_targetVariables (_v17_images _v19_variable) (_v18_otherImages _v19_variable))) : Prop)), ((∀
    (_v21_exponents : (Monomial _v16_width)), ((∀ (_v22_otherExponents : (Monomial _v16_width)), ((∀ (_v24_degreesAgree : ((∀
    (_v23_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v16_width)), ((_v21_exponents _v23_coordinate) =
    (_v22_otherExponents _v23_coordinate))) : Prop)), ((∀ (_v25_initial : (Polynomial _v1_F _v4_targetVariables)), ((∀
    (_v26_otherInitial : (Polynomial _v1_F _v4_targetVariables)), ((∀ (_v27_initialsAgree : (PolynomialEq _v1_F _v2_ring
    _v4_targetVariables _v25_initial _v26_otherInitial)), (PolynomialEq _v1_F _v2_ring _v4_targetVariables (applyMonomial _v1_F
    _v2_ring _v16_width _v4_targetVariables _v17_images _v21_exponents _v25_initial) (applyMonomial _v1_F _v2_ring _v16_width
    _v4_targetVariables _v18_otherImages _v22_otherExponents _v26_otherInitial))) : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) :
    Prop)) : Prop)) : Prop)) : Prop)) (fun (_v28_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F
    _v4_targetVariables) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v29_otherImages :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v31_imagesAgree : ((∀ (_v30_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), (PolynomialEq _v1_F
    _v2_ring _v4_targetVariables (_v28_images _v30_variable) (_v29_otherImages _v30_variable))) : Prop)) => (fun (_v32_exponents :
    (Monomial rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v33_otherExponents : (Monomial
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v35_degreesAgree : ((∀ (_v34_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((_v32_exponents
    _v34_coordinate) = (_v33_otherExponents _v34_coordinate))) : Prop)) => (fun (_v36_initial : (Polynomial _v1_F
    _v4_targetVariables)) => (fun (_v37_otherInitial : (Polynomial _v1_F _v4_targetVariables)) => (fun (_v38_initialsAgree :
    (PolynomialEq _v1_F _v2_ring _v4_targetVariables _v36_initial _v37_otherInitial)) => _v38_initialsAgree))))))))) (fun
    (_v39_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v51_previous : ((∀ (_v40_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables) _v39_width)), ((∀ (_v41_otherImages
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables) _v39_width)), ((∀
    (_v43_imagesAgree : ((∀ (_v42_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)), (PolynomialEq _v1_F
    _v2_ring _v4_targetVariables (_v40_images _v42_variable) (_v41_otherImages _v42_variable))) : Prop)), ((∀ (_v44_exponents :
    (Monomial _v39_width)), ((∀ (_v45_otherExponents : (Monomial _v39_width)), ((∀ (_v47_degreesAgree : ((∀ (_v46_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)), ((_v44_exponents _v46_coordinate) = (_v45_otherExponents
    _v46_coordinate))) : Prop)), ((∀ (_v48_initial : (Polynomial _v1_F _v4_targetVariables)), ((∀ (_v49_otherInitial : (Polynomial
    _v1_F _v4_targetVariables)), ((∀ (_v50_initialsAgree : (PolynomialEq _v1_F _v2_ring _v4_targetVariables _v48_initial
    _v49_otherInitial)), (PolynomialEq _v1_F _v2_ring _v4_targetVariables (applyMonomial _v1_F _v2_ring _v39_width
    _v4_targetVariables _v40_images _v44_exponents _v48_initial) (applyMonomial _v1_F _v2_ring _v39_width _v4_targetVariables
    _v41_otherImages _v45_otherExponents _v49_otherInitial))) : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) :
    Prop)) : Prop)) => (fun (_v52_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F
    _v4_targetVariables) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v39_width))) => (fun (_v53_otherImages :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v39_width))) => (fun (_v55_imagesAgree : ((∀ (_v54_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v39_width))),
    (PolynomialEq _v1_F _v2_ring _v4_targetVariables (_v52_images _v54_variable) (_v53_otherImages _v54_variable))) : Prop)) =>
    (fun (_v56_exponents : (Monomial (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v39_width))) => (fun
    (_v57_otherExponents : (Monomial (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v39_width))) => (fun
    (_v59_degreesAgree : ((∀ (_v58_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v39_width))), ((_v56_exponents _v58_coordinate) = (_v57_otherExponents
    _v58_coordinate))) : Prop)) => (fun (_v60_initial : (Polynomial _v1_F _v4_targetVariables)) => (fun (_v61_otherInitial :
    (Polynomial _v1_F _v4_targetVariables)) => (fun (_v62_initialsAgree : (PolynomialEq _v1_F _v2_ring _v4_targetVariables
    _v60_initial _v61_otherInitial)) => (_v51_previous (fun (_v63_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v39_width)) => (_v52_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v63_index))) (fun (_v64_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)) => (_v53_otherImages
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v64_index))) (fun (_v65_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)) => (_v55_imagesAgree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v65_index))) (fun (_v66_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)) => (_v56_exponents
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v66_index))) (fun (_v67_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)) => (_v57_otherExponents
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v67_index))) (fun (_v68_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)) => (_v59_degreesAgree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v68_index))) (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v52_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) (_v56_exponents
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) _v60_initial) (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v53_otherImages (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width))
    (_v57_otherExponents (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) _v61_otherInitial) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v56_exponents (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v39_width)) (fun (_v69_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (PolynomialEq _v1_F _v2_ring
    _v4_targetVariables (scaleByPowers _v1_F _v2_ring _v4_targetVariables (_v52_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) (_v56_exponents
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) _v60_initial) (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v53_otherImages (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) _v69_endpoint
    _v61_otherInitial))) (scale_inputs_congr _v1_F _v2_ring _v4_targetVariables (_v52_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) (_v53_otherImages
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) (_v55_imagesAgree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) (_v56_exponents
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) _v60_initial _v61_otherInitial _v62_initialsAgree)
    (_v57_otherExponents (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) (_v59_degreesAgree
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width))))))))))))))) _v3_sourceVariables) _v5_images
    _v6_otherImages _v8_imagesAgree _v9_exponents _v10_otherExponents _v12_degreesAgree _v13_initial _v14_otherInitial
    _v15_initialsAgree)

def coefficientWeight (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_polynomial : (Polynomial _v1_F _v3_variables)) (_v6_weight : (∀
    (_v5_argument : (Monomial _v3_variables)), _v1_F)) : _v1_F :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_polynomial) (fun
    (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v7_index) (_v6_weight ((termPowers _v1_F _v3_variables _v4_polynomial) _v7_index)))))

theorem coefficientWeight_zero (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_polynomial : (Polynomial _v1_F _v3_variables))
    (_v6_weight : (∀ (_v5_argument : (Monomial _v3_variables)), _v1_F)) (_v8_vanishes : ((∀ (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))), ((_v6_weight ((termPowers
    _v1_F _v3_variables _v4_polynomial) _v7_index)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) :
    Prop)) : ((coefficientWeight _v1_F _v2_ring _v3_variables _v4_polynomial _v6_weight) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables
    _v4_polynomial) (fun (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v4_polynomial))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v10_endpoint : _v1_F) =>
    (@Eq _v1_F (coefficientWeight _v1_F _v2_ring _v3_variables _v4_polynomial _v6_weight) _v10_endpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_polynomial) (fun
    (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v11_index) (_v6_weight ((termPowers _v1_F _v3_variables _v4_polynomial) _v11_index)))) (fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v13_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v13_index) (_v6_weight ((termPowers _v1_F _v3_variables _v4_polynomial) _v13_index))) _v14_endpoint)) (@Eq.ndrec _v1_F
    (_v6_weight ((termPowers _v1_F _v3_variables _v4_polynomial) _v13_index)) (fun (_v15_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v13_index) (_v6_weight ((termPowers _v1_F _v3_variables _v4_polynomial) _v13_index)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v13_index) _v15_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (_v8_vanishes
    _v13_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables
    _v4_polynomial) _v13_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_const_zero _v1_F _v2_ring (termCount _v1_F _v3_variables
    _v4_polynomial)))

def omitKey (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_key : (Monomial _v3_variables)) (_v6_weight : (∀ (_v5_argument :
    (Monomial _v3_variables)), _v1_F)) : (∀ (_v7_argument : (Monomial _v3_variables)), _v1_F) :=
  (fun (_v8_key : (Monomial _v3_variables)) => (XMLPrimitives.ifThenElse (monomialEqual _v3_variables _v8_key _v4_key)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (_v6_weight _v8_key)))

def omitKeys (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_keys :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables) _v4_count)) (_v7_weight : (∀ (_v6_argument :
    (Monomial _v3_variables)), _v1_F)) : (∀ (_v8_argument : (Monomial _v3_variables)), _v1_F) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (∀ (_v10_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables) _v9_width)), (∀
    (_v12_argument : (∀ (_v11_argument : (Monomial _v3_variables)), _v1_F)), (∀ (_v13_argument : (Monomial _v3_variables)),
    _v1_F)))) (fun (_v14_keys : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v16_weight : (∀ (_v15_argument : (Monomial _v3_variables)),
    _v1_F)) => _v16_weight)) (fun (_v17_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v22_previous : (∀
    (_v18_argument : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables) _v17_width)), (∀ (_v20_argument
    : (∀ (_v19_argument : (Monomial _v3_variables)), _v1_F)), (∀ (_v21_argument : (Monomial _v3_variables)), _v1_F)))) => (fun
    (_v23_keys : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v17_width))) => (fun (_v25_weight : (∀ (_v24_argument : (Monomial
    _v3_variables)), _v1_F)) => (_v22_previous (fun (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_width))
    => (_v23_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v17_width _v26_index))) (omitKey _v1_F _v2_ring
    _v3_variables (_v23_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v17_width)) _v25_weight)))))) _v4_count)
    _v5_keys _v7_weight)

theorem omitKey_congr (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_key : (Monomial _v3_variables)) (_v6_weight : (∀ (_v5_argument :
    (Monomial _v3_variables)), _v1_F)) (_v10_respectsKeys : ((∀ (_v7_first : (Monomial _v3_variables)), ((∀ (_v8_second :
    (Monomial _v3_variables)), ((((∀ (_v9_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)),
    ((_v7_first _v9_coordinate) = (_v8_second _v9_coordinate))) : Prop) → ((_v6_weight _v7_first) = (_v6_weight _v8_second))) :
    Prop)) : Prop)) : Prop)) : ((∀ (_v11_first : (Monomial _v3_variables)), ((∀ (_v12_second : (Monomial _v3_variables)), ((((∀
    (_v13_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)), ((_v11_first _v13_coordinate) =
    (_v12_second _v13_coordinate))) : Prop) → (((omitKey _v1_F _v2_ring _v3_variables _v4_key _v6_weight) _v11_first) = ((omitKey
    _v1_F _v2_ring _v3_variables _v4_key _v6_weight) _v12_second))) : Prop)) : Prop)) : Prop) :=
  (fun (_v14_first : (Monomial _v3_variables)) => (fun (_v15_second : (Monomial _v3_variables)) => (fun (_v17_same : ((∀
    (_v16_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)), ((_v14_first _v16_coordinate) =
    (_v15_second _v16_coordinate))) : Prop)) => (@Eq.ndrec _v1_F (_v6_weight _v14_first) (fun (_v18_endpoint : _v1_F) =>
    ((XMLPrimitives.ifThenElse (monomialEqual _v3_variables _v14_first _v4_key)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (_v6_weight _v14_first)) = (XMLPrimitives.ifThenElse
    (monomialEqual _v3_variables _v15_second _v4_key) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    _v18_endpoint))) (@Eq.ndrec Bool (monomialEqual _v3_variables _v14_first _v4_key) (fun (_v19_endpoint : Bool) =>
    ((XMLPrimitives.ifThenElse (monomialEqual _v3_variables _v14_first _v4_key)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (_v6_weight _v14_first)) = (XMLPrimitives.ifThenElse
    _v19_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (_v6_weight _v14_first)))) rfl
    (monomialEqual _v3_variables _v15_second _v4_key) (monomialEqual_congr_left _v3_variables _v14_first _v15_second _v4_key
    _v17_same)) (_v6_weight _v15_second) (_v10_respectsKeys _v14_first _v15_second _v17_same)))))

theorem omitKeys_laws (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_keys :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables) _v4_count)) (_v7_weight : (∀ (_v6_argument :
    (Monomial _v3_variables)), _v1_F)) (_v11_respectsKeys : ((∀ (_v8_first : (Monomial _v3_variables)), ((∀ (_v9_second :
    (Monomial _v3_variables)), ((((∀ (_v10_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)),
    ((_v8_first _v10_coordinate) = (_v9_second _v10_coordinate))) : Prop) → ((_v7_weight _v8_first) = (_v7_weight _v9_second))) :
    Prop)) : Prop)) : Prop)) : (And ((∀ (_v12_first : (Monomial _v3_variables)), ((∀ (_v13_second : (Monomial _v3_variables)),
    ((((∀ (_v14_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)), ((_v12_first _v14_coordinate) =
    (_v13_second _v14_coordinate))) : Prop) → (((omitKeys _v1_F _v2_ring _v3_variables _v4_count _v5_keys _v7_weight) _v12_first)
    = ((omitKeys _v1_F _v2_ring _v3_variables _v4_count _v5_keys _v7_weight) _v13_second))) : Prop)) : Prop)) : Prop) (And ((∀
    (_v15_key : (Monomial _v3_variables)), ((((_v7_weight _v15_key) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)) → (((omitKeys _v1_F _v2_ring _v3_variables _v4_count _v5_keys _v7_weight) _v15_key) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) : Prop)) : Prop) ((∀ (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)), (((omitKeys _v1_F _v2_ring _v3_variables _v4_count _v5_keys
    _v7_weight) (_v5_keys _v16_index)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) : Prop))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v17_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v18_keys : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables) _v17_count)), ((∀
    (_v20_weight : (∀ (_v19_argument : (Monomial _v3_variables)), _v1_F)), ((∀ (_v24_respectsKeys : ((∀ (_v21_first : (Monomial
    _v3_variables)), ((∀ (_v22_second : (Monomial _v3_variables)), ((((∀ (_v23_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)), ((_v21_first _v23_coordinate) = (_v22_second
    _v23_coordinate))) : Prop) → ((_v20_weight _v21_first) = (_v20_weight _v22_second))) : Prop)) : Prop)) : Prop)), (And ((∀
    (_v25_first : (Monomial _v3_variables)), ((∀ (_v26_second : (Monomial _v3_variables)), ((((∀ (_v27_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)), ((_v25_first _v27_coordinate) = (_v26_second
    _v27_coordinate))) : Prop) → (((omitKeys _v1_F _v2_ring _v3_variables _v17_count _v18_keys _v20_weight) _v25_first) =
    ((omitKeys _v1_F _v2_ring _v3_variables _v17_count _v18_keys _v20_weight) _v26_second))) : Prop)) : Prop)) : Prop) (And ((∀
    (_v28_key : (Monomial _v3_variables)), ((((_v20_weight _v28_key) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)) → (((omitKeys _v1_F _v2_ring _v3_variables _v17_count _v18_keys _v20_weight) _v28_key) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) : Prop)) : Prop) ((∀ (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v17_count)), (((omitKeys _v1_F _v2_ring _v3_variables _v17_count _v18_keys
    _v20_weight) (_v18_keys _v29_index)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) : Prop)))) :
    Prop)) : Prop)) : Prop)) (fun (_v30_keys : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v32_weight : (∀ (_v31_argument : (Monomial _v3_variables)),
    _v1_F)) => (fun (_v36_respectsKeys : ((∀ (_v33_first : (Monomial _v3_variables)), ((∀ (_v34_second : (Monomial
    _v3_variables)), ((((∀ (_v35_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)), ((_v33_first
    _v35_coordinate) = (_v34_second _v35_coordinate))) : Prop) → ((_v32_weight _v33_first) = (_v32_weight _v34_second))) : Prop))
    : Prop)) : Prop)) => (And.intro _v36_respectsKeys (And.intro (fun (_v37_key : (Monomial _v3_variables)) => (fun (_v38_vanishes
    : ((_v32_weight _v37_key) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) => _v38_vanishes)) (fun
    (_v39_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim ((_v32_weight (_v30_keys _v39_index)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v39_index))))))) (fun (_v40_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v53_previous : ((∀ (_v41_keys :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables) _v40_count)), ((∀ (_v43_weight : (∀
    (_v42_argument : (Monomial _v3_variables)), _v1_F)), ((∀ (_v47_respectsKeys : ((∀ (_v44_first : (Monomial _v3_variables)), ((∀
    (_v45_second : (Monomial _v3_variables)), ((((∀ (_v46_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_variables)), ((_v44_first _v46_coordinate) = (_v45_second _v46_coordinate))) : Prop) → ((_v43_weight _v44_first) =
    (_v43_weight _v45_second))) : Prop)) : Prop)) : Prop)), (And ((∀ (_v48_first : (Monomial _v3_variables)), ((∀ (_v49_second :
    (Monomial _v3_variables)), ((((∀ (_v50_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)),
    ((_v48_first _v50_coordinate) = (_v49_second _v50_coordinate))) : Prop) → (((omitKeys _v1_F _v2_ring _v3_variables _v40_count
    _v41_keys _v43_weight) _v48_first) = ((omitKeys _v1_F _v2_ring _v3_variables _v40_count _v41_keys _v43_weight) _v49_second)))
    : Prop)) : Prop)) : Prop) (And ((∀ (_v51_key : (Monomial _v3_variables)), ((((_v43_weight _v51_key) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) → (((omitKeys _v1_F _v2_ring _v3_variables _v40_count
    _v41_keys _v43_weight) _v51_key) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) : Prop)) : Prop)
    ((∀ (_v52_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v40_count)), (((omitKeys _v1_F _v2_ring _v3_variables
    _v40_count _v41_keys _v43_weight) (_v41_keys _v52_index)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring))) : Prop)))) : Prop)) : Prop)) : Prop)) => (fun (_v54_keys : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Monomial _v3_variables) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_count))) => (fun (_v56_weight : (∀
    (_v55_argument : (Monomial _v3_variables)), _v1_F)) => (fun (_v60_respectsKeys : ((∀ (_v57_first : (Monomial _v3_variables)),
    ((∀ (_v58_second : (Monomial _v3_variables)), ((((∀ (_v59_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_variables)), ((_v57_first _v59_coordinate) = (_v58_second _v59_coordinate))) : Prop) → ((_v56_weight _v57_first) =
    (_v56_weight _v58_second))) : Prop)) : Prop)) : Prop)) => (And.intro (And.left (_v53_previous (fun (_v61_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v40_count)) => (_v54_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v40_count _v61_index))) (omitKey _v1_F _v2_ring _v3_variables
    (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) _v56_weight) (omitKey_congr _v1_F _v2_ring
    _v3_variables (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) _v56_weight _v60_respectsKeys)))
    (And.intro (fun (_v62_key : (Monomial _v3_variables)) => (fun (_v63_vanishes : ((_v56_weight _v62_key) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) => ((And.left (And.right (_v53_previous (fun
    (_v64_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v40_count)) => (_v54_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v40_count _v64_index))) (omitKey _v1_F _v2_ring _v3_variables
    (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) _v56_weight) (omitKey_congr _v1_F _v2_ring
    _v3_variables (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) _v56_weight
    _v60_respectsKeys)))) _v62_key (@Bool.rec (fun (_v65_test : Bool) => ((XMLPrimitives.ifThenElse _v65_test
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (_v56_weight _v62_key)) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) _v63_vanishes rfl (monomialEqual _v3_variables
    _v62_key (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count))))))) (fun (_v66_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_count))) =>
    (xmlSumElim% ((fun (_v67_first : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count) = _v66_index)) =>
    (@Eq.ndrec (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    _v40_count)) (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count) (fun (_v68_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_count))) =>
    (((omitKeys _v1_F _v2_ring _v3_variables _v40_count (fun (_v69_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v40_count)) => (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v40_count _v69_index))) (omitKey _v1_F
    _v2_ring _v3_variables (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) _v56_weight))
    (_v54_keys _v68_endpoint)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((And.left (And.right
    (_v53_previous (fun (_v70_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v40_count)) => (_v54_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v40_count _v70_index))) (omitKey _v1_F _v2_ring _v3_variables
    (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) _v56_weight) (omitKey_congr _v1_F _v2_ring
    _v3_variables (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) _v56_weight
    _v60_respectsKeys)))) (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) (@Eq.ndrec Bool true
    (fun (_v71_endpoint : Bool) => ((XMLPrimitives.ifThenElse _v71_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (_v56_weight (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)))) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) rfl (monomialEqual _v3_variables (_v54_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) (_v54_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count))) (@Eq.ndrec Bool (monomialEqual _v3_variables (_v54_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) (_v54_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count))) (fun (_v72_endpoint : Bool) => (@Eq Bool _v72_endpoint
    (monomialEqual _v3_variables (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) (_v54_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count))))) rfl true ((And.right (monomialEqual_spec _v3_variables
    (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) (_v54_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)))) (fun (_v73_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)) => rfl))))) _v66_index _v67_first))) ((fun (_v75_tail :
    (PSigma (fun (_v74_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v40_count)) =>
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v40_count _v74_index) = _v66_index)))) => (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_count))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v40_count (PSigma.fst _v75_tail)) (fun (_v76_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v40_count))) =>
    (((omitKeys _v1_F _v2_ring _v3_variables _v40_count (fun (_v77_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v40_count)) => (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v40_count _v77_index))) (omitKey _v1_F
    _v2_ring _v3_variables (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) _v56_weight))
    (_v54_keys _v76_endpoint)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) ((And.right (And.right
    (_v53_previous (fun (_v78_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v40_count)) => (_v54_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v40_count _v78_index))) (omitKey _v1_F _v2_ring _v3_variables
    (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) _v56_weight) (omitKey_congr _v1_F _v2_ring
    _v3_variables (_v54_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v40_count)) _v56_weight
    _v60_respectsKeys)))) (PSigma.fst _v75_tail)) _v66_index (PSigma.snd _v75_tail))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSuccessorView _v40_count _v66_index))))))))))) _v4_count) _v5_keys
    _v7_weight _v11_respectsKeys)

theorem splitWeight (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_polynomial : (Polynomial _v1_F _v3_variables)) (_v6_weight : (∀
    (_v5_argument : (Monomial _v3_variables)), _v1_F)) (_v10_respectsKeys : ((∀ (_v7_first : (Monomial _v3_variables)), ((∀
    (_v8_second : (Monomial _v3_variables)), ((((∀ (_v9_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_variables)), ((_v7_first _v9_coordinate) = (_v8_second _v9_coordinate))) : Prop) → ((_v6_weight _v7_first) = (_v6_weight
    _v8_second))) : Prop)) : Prop)) : Prop)) (_v11_key : (Monomial _v3_variables)) : ((coefficientWeight _v1_F _v2_ring
    _v3_variables _v4_polynomial _v6_weight) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_variables _v4_polynomial
    _v11_key) (_v6_weight _v11_key)) (coefficientWeight _v1_F _v2_ring _v3_variables _v4_polynomial (omitKey _v1_F _v2_ring
    _v3_variables _v11_key _v6_weight)))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables
    _v4_polynomial) (fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v4_polynomial))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse
    (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v12_index) _v11_key) ((termCoefficients _v1_F
    _v3_variables _v4_polynomial) _v12_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v6_weight
    _v11_key)))) (fun (_v13_endpoint : _v1_F) => ((coefficientWeight _v1_F _v2_ring _v3_variables _v4_polynomial _v6_weight) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v13_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_polynomial) (fun
    (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v14_index) ((omitKey _v1_F _v2_ring _v3_variables _v11_key _v6_weight) ((termPowers _v1_F _v3_variables _v4_polynomial)
    _v14_index)))))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F
    _v3_variables _v4_polynomial) (fun (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_variables _v4_polynomial))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse (monomialEqual _v3_variables
    ((termPowers _v1_F _v3_variables _v4_polynomial) _v15_index) _v11_key) ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v15_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v6_weight _v11_key))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v15_index) ((omitKey _v1_F _v2_ring _v3_variables _v11_key _v6_weight) ((termPowers _v1_F _v3_variables _v4_polynomial)
    _v15_index)))))) (fun (_v16_endpoint : _v1_F) => (@Eq _v1_F (coefficientWeight _v1_F _v2_ring _v3_variables _v4_polynomial
    _v6_weight) _v16_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F
    _v3_variables _v4_polynomial) (fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_variables _v4_polynomial))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients
    _v1_F _v3_variables _v4_polynomial) _v17_index) (_v6_weight ((termPowers _v1_F _v3_variables _v4_polynomial) _v17_index))))
    (fun (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (XMLPrimitives.ifThenElse (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v18_index)
    _v11_key) ((termCoefficients _v1_F _v3_variables _v4_polynomial) _v18_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v6_weight _v11_key))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v18_index) ((omitKey _v1_F _v2_ring _v3_variables _v11_key _v6_weight) ((termPowers _v1_F _v3_variables _v4_polynomial)
    _v18_index))))) (fun (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v4_polynomial))) => ((@Bool.rec (fun (_v20_test : Bool) => ((((monomialEqual _v3_variables ((termPowers _v1_F _v3_variables
    _v4_polynomial) _v19_index) _v11_key) = _v20_test) → ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_variables _v4_polynomial) _v19_index) (_v6_weight ((termPowers _v1_F _v3_variables
    _v4_polynomial) _v19_index))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse _v20_test ((termCoefficients
    _v1_F _v3_variables _v4_polynomial) _v19_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (_v6_weight _v11_key)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_variables _v4_polynomial) _v19_index) (XMLPrimitives.ifThenElse _v20_test
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (_v6_weight ((termPowers _v1_F _v3_variables
    _v4_polynomial) _v19_index))))))) : Prop)) (fun (_v21_decided : ((monomialEqual _v3_variables ((termPowers _v1_F _v3_variables
    _v4_polynomial) _v19_index) _v11_key) = false)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (fun (_v22_endpoint : _v1_F) => ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_variables _v4_polynomial) _v19_index) (_v6_weight ((termPowers _v1_F _v3_variables
    _v4_polynomial) _v19_index))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v22_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v19_index) (_v6_weight ((termPowers _v1_F _v3_variables _v4_polynomial) _v19_index)))))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables
    _v4_polynomial) _v19_index) (_v6_weight ((termPowers _v1_F _v3_variables _v4_polynomial) _v19_index)))) (fun (_v23_endpoint :
    _v1_F) => (@Eq _v1_F _v23_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial) _v19_index) (_v6_weight ((termPowers _v1_F _v3_variables
    _v4_polynomial) _v19_index)))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients
    _v1_F _v3_variables _v4_polynomial) _v19_index) (_v6_weight ((termPowers _v1_F _v3_variables _v4_polynomial) _v19_index)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial) _v19_index) (_v6_weight ((termPowers _v1_F _v3_variables
    _v4_polynomial) _v19_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (_v6_weight _v11_key)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (_v6_weight _v11_key)) (fun (_v24_endpoint : _v1_F) => (@Eq _v1_F _v24_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring) (_v6_weight _v11_key)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero_mul _v1_F _v2_ring (_v6_weight _v11_key))))) (fun (_v25_decided :
    ((monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v19_index) _v11_key) = true)) => (@Eq.ndrec
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables
    _v4_polynomial) _v19_index) (_v6_weight _v11_key)) (fun (_v26_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v19_index) (_v6_weight ((termPowers _v1_F _v3_variables _v4_polynomial) _v19_index))) _v26_endpoint)) (@Eq.ndrec _v1_F
    (_v6_weight ((termPowers _v1_F _v3_variables _v4_polynomial) _v19_index)) (fun (_v27_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v19_index) (_v6_weight ((termPowers _v1_F _v3_variables _v4_polynomial) _v19_index)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v19_index) _v27_endpoint))) rfl (_v6_weight _v11_key) (_v10_respectsKeys ((termPowers _v1_F _v3_variables _v4_polynomial)
    _v19_index) _v11_key ((And.left (monomialEqual_spec _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v19_index)
    _v11_key)) _v25_decided))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v19_index) (_v6_weight _v11_key)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients
    _v1_F _v3_variables _v4_polynomial) _v19_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (fun (_v28_endpoint : _v1_F) => (@Eq
    _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables
    _v4_polynomial) _v19_index) (_v6_weight _v11_key)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v19_index) (_v6_weight _v11_key)) _v28_endpoint))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add
    _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables
    _v4_polynomial) _v19_index) (_v6_weight _v11_key)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun
    (_v29_endpoint : _v1_F) => (@Eq _v1_F _v29_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v19_index) (_v6_weight _v11_key)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v19_index) (_v6_weight _v11_key)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v19_index) (_v6_weight _v11_key)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients
    _v1_F _v3_variables _v4_polynomial) _v19_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables
    _v4_polynomial) _v19_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v30_endpoint :
    _v1_F) => (@Eq _v1_F _v30_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients
    _v1_F _v3_variables _v4_polynomial) _v19_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_zero _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables
    _v4_polynomial) _v19_index)))))) (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v19_index)
    _v11_key)) rfl))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_polynomial) (fun
    (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse (monomialEqual _v3_variables
    ((termPowers _v1_F _v3_variables _v4_polynomial) _v31_index) _v11_key) ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v31_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v6_weight _v11_key))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_polynomial) (fun
    (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_polynomial))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_variables _v4_polynomial)
    _v32_index) ((omitKey _v1_F _v2_ring _v3_variables _v11_key _v6_weight) ((termPowers _v1_F _v3_variables _v4_polynomial)
    _v32_index)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_add _v1_F _v2_ring (termCount _v1_F _v3_variables
    _v4_polynomial) (fun (_v33_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v4_polynomial))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (XMLPrimitives.ifThenElse
    (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v33_index) _v11_key) ((termCoefficients _v1_F
    _v3_variables _v4_polynomial) _v33_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (_v6_weight
    _v11_key))) (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables
    _v4_polynomial))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_variables _v4_polynomial) _v34_index) ((omitKey _v1_F _v2_ring _v3_variables _v11_key _v6_weight) ((termPowers _v1_F
    _v3_variables _v4_polynomial) _v34_index)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (coefficient _v1_F _v2_ring _v3_variables _v4_polynomial _v11_key) (_v6_weight _v11_key)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_variables _v4_polynomial
    _v11_key) (_v6_weight _v11_key)) (fun (_v35_endpoint : _v1_F) => (@Eq _v1_F _v35_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_variables _v4_polynomial
    _v11_key) (_v6_weight _v11_key)))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F
    _v3_variables _v4_polynomial) (fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_variables _v4_polynomial))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (XMLPrimitives.ifThenElse (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables _v4_polynomial) _v36_index) _v11_key)
    ((termCoefficients _v1_F _v3_variables _v4_polynomial) _v36_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F
    _v2_ring)) (_v6_weight _v11_key)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v1_F _v2_ring (termCount _v1_F
    _v3_variables _v4_polynomial) (fun (_v37_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_variables _v4_polynomial))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_variables ((termPowers _v1_F _v3_variables
    _v4_polynomial) _v37_index) _v11_key) ((termCoefficients _v1_F _v3_variables _v4_polynomial) _v37_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (_v6_weight _v11_key))))

theorem restoreKeys (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (Polynomial _v1_F _v3_variables)) (_v5_right : (Polynomial _v1_F
    _v3_variables)) (_v6_agree : (PolynomialEq _v1_F _v2_ring _v3_variables _v4_left _v5_right)) (_v7_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v8_keys : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial
    _v3_variables) _v7_count)) (_v10_weight : (∀ (_v9_argument : (Monomial _v3_variables)), _v1_F)) (_v14_respectsKeys : ((∀
    (_v11_first : (Monomial _v3_variables)), ((∀ (_v12_second : (Monomial _v3_variables)), ((((∀ (_v13_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)), ((_v11_first _v13_coordinate) = (_v12_second
    _v13_coordinate))) : Prop) → ((_v10_weight _v11_first) = (_v10_weight _v12_second))) : Prop)) : Prop)) : Prop)) :
    ((((coefficientWeight _v1_F _v2_ring _v3_variables _v4_left (omitKeys _v1_F _v2_ring _v3_variables _v7_count _v8_keys
    _v10_weight)) = (coefficientWeight _v1_F _v2_ring _v3_variables _v5_right (omitKeys _v1_F _v2_ring _v3_variables _v7_count
    _v8_keys _v10_weight))) → ((coefficientWeight _v1_F _v2_ring _v3_variables _v4_left _v10_weight) = (coefficientWeight _v1_F
    _v2_ring _v3_variables _v5_right _v10_weight))) : Prop) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v15_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v16_keys : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables) _v15_count)), ((∀
    (_v18_weight : (∀ (_v17_argument : (Monomial _v3_variables)), _v1_F)), ((∀ (_v22_respectsKeys : ((∀ (_v19_first : (Monomial
    _v3_variables)), ((∀ (_v20_second : (Monomial _v3_variables)), ((((∀ (_v21_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)), ((_v19_first _v21_coordinate) = (_v20_second
    _v21_coordinate))) : Prop) → ((_v18_weight _v19_first) = (_v18_weight _v20_second))) : Prop)) : Prop)) : Prop)),
    ((((coefficientWeight _v1_F _v2_ring _v3_variables _v4_left (omitKeys _v1_F _v2_ring _v3_variables _v15_count _v16_keys
    _v18_weight)) = (coefficientWeight _v1_F _v2_ring _v3_variables _v5_right (omitKeys _v1_F _v2_ring _v3_variables _v15_count
    _v16_keys _v18_weight))) → ((coefficientWeight _v1_F _v2_ring _v3_variables _v4_left _v18_weight) = (coefficientWeight _v1_F
    _v2_ring _v3_variables _v5_right _v18_weight))) : Prop)) : Prop)) : Prop)) : Prop)) (fun (_v23_keys :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v25_weight : (∀ (_v24_argument : (Monomial _v3_variables)),
    _v1_F)) => (fun (_v29_respectsKeys : ((∀ (_v26_first : (Monomial _v3_variables)), ((∀ (_v27_second : (Monomial
    _v3_variables)), ((((∀ (_v28_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)), ((_v26_first
    _v28_coordinate) = (_v27_second _v28_coordinate))) : Prop) → ((_v25_weight _v26_first) = (_v25_weight _v27_second))) : Prop))
    : Prop)) : Prop)) => (fun (_v30_agreement : ((coefficientWeight _v1_F _v2_ring _v3_variables _v4_left _v25_weight) =
    (coefficientWeight _v1_F _v2_ring _v3_variables _v5_right _v25_weight))) => _v30_agreement)))) (fun (_v31_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v39_previous : ((∀ (_v32_keys :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables) _v31_count)), ((∀ (_v34_weight : (∀
    (_v33_argument : (Monomial _v3_variables)), _v1_F)), ((∀ (_v38_respectsKeys : ((∀ (_v35_first : (Monomial _v3_variables)), ((∀
    (_v36_second : (Monomial _v3_variables)), ((((∀ (_v37_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_variables)), ((_v35_first _v37_coordinate) = (_v36_second _v37_coordinate))) : Prop) → ((_v34_weight _v35_first) =
    (_v34_weight _v36_second))) : Prop)) : Prop)) : Prop)), ((((coefficientWeight _v1_F _v2_ring _v3_variables _v4_left (omitKeys
    _v1_F _v2_ring _v3_variables _v31_count _v32_keys _v34_weight)) = (coefficientWeight _v1_F _v2_ring _v3_variables _v5_right
    (omitKeys _v1_F _v2_ring _v3_variables _v31_count _v32_keys _v34_weight))) → ((coefficientWeight _v1_F _v2_ring _v3_variables
    _v4_left _v34_weight) = (coefficientWeight _v1_F _v2_ring _v3_variables _v5_right _v34_weight))) : Prop)) : Prop)) : Prop)) :
    Prop)) => (fun (_v40_keys : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Monomial _v3_variables)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v31_count))) => (fun (_v42_weight : (∀ (_v41_argument : (Monomial
    _v3_variables)), _v1_F)) => (fun (_v46_respectsKeys : ((∀ (_v43_first : (Monomial _v3_variables)), ((∀ (_v44_second :
    (Monomial _v3_variables)), ((((∀ (_v45_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_variables)),
    ((_v43_first _v45_coordinate) = (_v44_second _v45_coordinate))) : Prop) → ((_v42_weight _v43_first) = (_v42_weight
    _v44_second))) : Prop)) : Prop)) : Prop)) => (fun (_v49_agreement : ((coefficientWeight _v1_F _v2_ring _v3_variables _v4_left
    (omitKeys _v1_F _v2_ring _v3_variables _v31_count (fun (_v47_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v31_count)) => (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v31_count _v47_index))) (omitKey _v1_F
    _v2_ring _v3_variables (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count)) _v42_weight))) =
    (coefficientWeight _v1_F _v2_ring _v3_variables _v5_right (omitKeys _v1_F _v2_ring _v3_variables _v31_count (fun (_v48_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v31_count)) => (_v40_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v31_count _v48_index))) (omitKey _v1_F _v2_ring _v3_variables
    (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count)) _v42_weight))))) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (coefficient _v1_F _v2_ring _v3_variables _v5_right (_v40_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count))) (_v42_weight (_v40_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count)))) (coefficientWeight _v1_F _v2_ring _v3_variables
    _v5_right (omitKey _v1_F _v2_ring _v3_variables (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v31_count)) _v42_weight))) (fun (_v50_endpoint : _v1_F) => (@Eq _v1_F (coefficientWeight _v1_F _v2_ring _v3_variables
    _v4_left _v42_weight) _v50_endpoint)) (@Eq.ndrec _v1_F (coefficientWeight _v1_F _v2_ring _v3_variables _v4_left (omitKey _v1_F
    _v2_ring _v3_variables (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count)) _v42_weight)) (fun
    (_v51_endpoint : _v1_F) => (@Eq _v1_F (coefficientWeight _v1_F _v2_ring _v3_variables _v4_left _v42_weight)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (coefficient _v1_F _v2_ring _v3_variables _v5_right (_v40_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count))) (_v42_weight (_v40_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count)))) _v51_endpoint))) (@Eq.ndrec _v1_F (coefficient _v1_F
    _v2_ring _v3_variables _v4_left (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count))) (fun
    (_v52_endpoint : _v1_F) => (@Eq _v1_F (coefficientWeight _v1_F _v2_ring _v3_variables _v4_left _v42_weight)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v52_endpoint (_v42_weight (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count))))
    (coefficientWeight _v1_F _v2_ring _v3_variables _v4_left (omitKey _v1_F _v2_ring _v3_variables (_v40_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count)) _v42_weight))))) (splitWeight _v1_F _v2_ring
    _v3_variables _v4_left _v42_weight _v46_respectsKeys (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v31_count))) (coefficient _v1_F _v2_ring _v3_variables _v5_right (_v40_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count))) (_v6_agree (_v40_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count)))) (coefficientWeight _v1_F _v2_ring _v3_variables
    _v5_right (omitKey _v1_F _v2_ring _v3_variables (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v31_count)) _v42_weight)) (_v39_previous (fun (_v53_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v31_count)) =>
    (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v31_count _v53_index))) (omitKey _v1_F _v2_ring
    _v3_variables (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count)) _v42_weight) (omitKey_congr
    _v1_F _v2_ring _v3_variables (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count)) _v42_weight
    _v46_respectsKeys) _v49_agreement)) (coefficientWeight _v1_F _v2_ring _v3_variables _v5_right _v42_weight) (@Eq.ndrec _v1_F
    (coefficientWeight _v1_F _v2_ring _v3_variables _v5_right _v42_weight) (fun (_v54_endpoint : _v1_F) => (@Eq _v1_F
    _v54_endpoint (coefficientWeight _v1_F _v2_ring _v3_variables _v5_right _v42_weight))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (coefficient _v1_F _v2_ring _v3_variables _v5_right (_v40_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count))) (_v42_weight (_v40_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count)))) (coefficientWeight _v1_F _v2_ring _v3_variables
    _v5_right (omitKey _v1_F _v2_ring _v3_variables (_v40_keys (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v31_count)) _v42_weight))) (splitWeight _v1_F _v2_ring _v3_variables _v5_right _v42_weight _v46_respectsKeys (_v40_keys
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v31_count))))))))))) _v7_count) _v8_keys _v10_weight
    _v14_respectsKeys)

theorem coefficientWeight_congr (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_left : (Polynomial _v1_F _v3_variables)) (_v5_right :
    (Polynomial _v1_F _v3_variables)) (_v6_agree : (PolynomialEq _v1_F _v2_ring _v3_variables _v4_left _v5_right)) (_v8_weight :
    (∀ (_v7_argument : (Monomial _v3_variables)), _v1_F)) (_v12_respectsKeys : ((∀ (_v9_first : (Monomial _v3_variables)), ((∀
    (_v10_second : (Monomial _v3_variables)), ((((∀ (_v11_coordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_variables)), ((_v9_first _v11_coordinate) = (_v10_second _v11_coordinate))) : Prop) → ((_v8_weight _v9_first) =
    (_v8_weight _v10_second))) : Prop)) : Prop)) : Prop)) : ((coefficientWeight _v1_F _v2_ring _v3_variables _v4_left _v8_weight)
    = (coefficientWeight _v1_F _v2_ring _v3_variables _v5_right _v8_weight)) :=
  ((restoreKeys _v1_F _v2_ring _v3_variables _v4_left _v5_right _v6_agree (termCount _v1_F _v3_variables _v4_left) (termPowers
    _v1_F _v3_variables _v4_left) _v8_weight _v12_respectsKeys) ((restoreKeys _v1_F _v2_ring _v3_variables _v4_left _v5_right
    _v6_agree (termCount _v1_F _v3_variables _v5_right) (termPowers _v1_F _v3_variables _v5_right) (omitKeys _v1_F _v2_ring
    _v3_variables (termCount _v1_F _v3_variables _v4_left) (termPowers _v1_F _v3_variables _v4_left) _v8_weight) (And.left
    (omitKeys_laws _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v4_left) (termPowers _v1_F _v3_variables _v4_left)
    _v8_weight _v12_respectsKeys))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (fun
    (_v13_endpoint : _v1_F) => (@Eq _v1_F (coefficientWeight _v1_F _v2_ring _v3_variables _v4_left (omitKeys _v1_F _v2_ring
    _v3_variables (termCount _v1_F _v3_variables _v5_right) (termPowers _v1_F _v3_variables _v5_right) (omitKeys _v1_F _v2_ring
    _v3_variables (termCount _v1_F _v3_variables _v4_left) (termPowers _v1_F _v3_variables _v4_left) _v8_weight))) _v13_endpoint))
    (coefficientWeight_zero _v1_F _v2_ring _v3_variables _v4_left (omitKeys _v1_F _v2_ring _v3_variables (termCount _v1_F
    _v3_variables _v5_right) (termPowers _v1_F _v3_variables _v5_right) (omitKeys _v1_F _v2_ring _v3_variables (termCount _v1_F
    _v3_variables _v4_left) (termPowers _v1_F _v3_variables _v4_left) _v8_weight)) (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_left))) => ((And.left (And.right
    (omitKeys_laws _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v5_right) (termPowers _v1_F _v3_variables
    _v5_right) (omitKeys _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v4_left) (termPowers _v1_F _v3_variables
    _v4_left) _v8_weight) (And.left (omitKeys_laws _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v4_left)
    (termPowers _v1_F _v3_variables _v4_left) _v8_weight _v12_respectsKeys))))) ((termPowers _v1_F _v3_variables _v4_left)
    _v14_index) ((And.right (And.right (omitKeys_laws _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v4_left)
    (termPowers _v1_F _v3_variables _v4_left) _v8_weight _v12_respectsKeys))) _v14_index)))) (coefficientWeight _v1_F _v2_ring
    _v3_variables _v5_right (omitKeys _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v5_right) (termPowers _v1_F
    _v3_variables _v5_right) (omitKeys _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v4_left) (termPowers _v1_F
    _v3_variables _v4_left) _v8_weight))) (@Eq.ndrec _v1_F (coefficientWeight _v1_F _v2_ring _v3_variables _v5_right (omitKeys
    _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v5_right) (termPowers _v1_F _v3_variables _v5_right) (omitKeys
    _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v4_left) (termPowers _v1_F _v3_variables _v4_left) _v8_weight)))
    (fun (_v15_endpoint : _v1_F) => (@Eq _v1_F _v15_endpoint (coefficientWeight _v1_F _v2_ring _v3_variables _v5_right (omitKeys
    _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v5_right) (termPowers _v1_F _v3_variables _v5_right) (omitKeys
    _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v4_left) (termPowers _v1_F _v3_variables _v4_left)
    _v8_weight))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring) (coefficientWeight_zero _v1_F
    _v2_ring _v3_variables _v5_right (omitKeys _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v5_right) (termPowers
    _v1_F _v3_variables _v5_right) (omitKeys _v1_F _v2_ring _v3_variables (termCount _v1_F _v3_variables _v4_left) (termPowers
    _v1_F _v3_variables _v4_left) _v8_weight)) (And.right (And.right (omitKeys_laws _v1_F _v2_ring _v3_variables (termCount _v1_F
    _v3_variables _v5_right) (termPowers _v1_F _v3_variables _v5_right) (omitKeys _v1_F _v2_ring _v3_variables (termCount _v1_F
    _v3_variables _v4_left) (termPowers _v1_F _v3_variables _v4_left) _v8_weight) (And.left (omitKeys_laws _v1_F _v2_ring
    _v3_variables (termCount _v1_F _v3_variables _v4_left) (termPowers _v1_F _v3_variables _v4_left) _v8_weight
    _v12_respectsKeys))))))))))

theorem scale_congr (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_image : (Polynomial _v1_F _v3_variables)) (_v5_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_first : (Polynomial _v1_F _v3_variables)) (_v7_second : (Polynomial
    _v1_F _v3_variables)) (_v8_agreement : (PolynomialEq _v1_F _v2_ring _v3_variables _v6_first _v7_second)) : (PolynomialEq _v1_F
    _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v6_first) (scaleByPowers _v1_F
    _v2_ring _v3_variables _v4_image _v5_degree _v7_second)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (PolynomialEq _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v9_degree _v6_first)
    (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v9_degree _v7_second))) _v8_agreement (fun (_v10_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v11_previous : (PolynomialEq _v1_F _v2_ring _v3_variables
    (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v10_degree _v6_first) (scaleByPowers _v1_F _v2_ring _v3_variables
    _v4_image _v10_degree _v7_second))) => (mul_congr _v1_F _v2_ring _v3_variables _v4_image _v4_image (scaleByPowers _v1_F
    _v2_ring _v3_variables _v4_image _v10_degree _v6_first) (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v10_degree
    _v7_second) (polynomialEq_refl _v1_F _v2_ring _v3_variables _v4_image) _v11_previous))) _v5_degree)

theorem applyMonomial_congr_accumulator (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing
    _v1_F)) (_v3_sourceVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_targetVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v4_targetVariables) _v3_sourceVariables)) (_v6_exponents : (Monomial _v3_sourceVariables)) (_v7_first :
    (Polynomial _v1_F _v4_targetVariables)) (_v8_second : (Polynomial _v1_F _v4_targetVariables)) (_v9_agreement : (PolynomialEq
    _v1_F _v2_ring _v4_targetVariables _v7_first _v8_second)) : (PolynomialEq _v1_F _v2_ring _v4_targetVariables (applyMonomial
    _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v6_exponents _v7_first) (applyMonomial _v1_F _v2_ring
    _v3_sourceVariables _v4_targetVariables _v5_images _v6_exponents _v8_second)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v11_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables) _v10_width)),
    ((∀ (_v12_powers : (Monomial _v10_width)), ((∀ (_v13_first : (Polynomial _v1_F _v4_targetVariables)), ((∀ (_v14_second :
    (Polynomial _v1_F _v4_targetVariables)), ((∀ (_v15_agreement : (PolynomialEq _v1_F _v2_ring _v4_targetVariables _v13_first
    _v14_second)), (PolynomialEq _v1_F _v2_ring _v4_targetVariables (applyMonomial _v1_F _v2_ring _v10_width _v4_targetVariables
    _v11_images _v12_powers _v13_first) (applyMonomial _v1_F _v2_ring _v10_width _v4_targetVariables _v11_images _v12_powers
    _v14_second))) : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) (fun (_v16_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v17_powers : (Monomial
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v18_first : (Polynomial _v1_F _v4_targetVariables)) => (fun
    (_v19_second : (Polynomial _v1_F _v4_targetVariables)) => (fun (_v20_agreement : (PolynomialEq _v1_F _v2_ring
    _v4_targetVariables _v18_first _v19_second)) => _v20_agreement))))) (fun (_v21_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v27_previous : ((∀ (_v22_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables) _v21_width)), ((∀ (_v23_powers :
    (Monomial _v21_width)), ((∀ (_v24_first : (Polynomial _v1_F _v4_targetVariables)), ((∀ (_v25_second : (Polynomial _v1_F
    _v4_targetVariables)), ((∀ (_v26_agreement : (PolynomialEq _v1_F _v2_ring _v4_targetVariables _v24_first _v25_second)),
    (PolynomialEq _v1_F _v2_ring _v4_targetVariables (applyMonomial _v1_F _v2_ring _v21_width _v4_targetVariables _v22_images
    _v23_powers _v24_first) (applyMonomial _v1_F _v2_ring _v21_width _v4_targetVariables _v22_images _v23_powers _v25_second))) :
    Prop)) : Prop)) : Prop)) : Prop)) : Prop)) => (fun (_v28_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v4_targetVariables) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_width))) => (fun
    (_v29_powers : (Monomial (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_width))) => (fun (_v30_first :
    (Polynomial _v1_F _v4_targetVariables)) => (fun (_v31_second : (Polynomial _v1_F _v4_targetVariables)) => (fun (_v32_agreement
    : (PolynomialEq _v1_F _v2_ring _v4_targetVariables _v30_first _v31_second)) => (_v27_previous (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v28_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v33_index))) (fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v29_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v34_index))) (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) (_v29_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v30_first) (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) (_v29_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v31_second) (scale_congr _v1_F _v2_ring
    _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) (_v29_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v30_first _v31_second _v32_agreement)))))))))
    _v3_sourceVariables) _v5_images _v6_exponents _v7_first _v8_second _v9_agreement)

theorem scale_product_left (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_image : (Polynomial _v1_F _v3_variables)) (_v5_degree
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_first : (Polynomial _v1_F _v3_variables)) (_v7_second : (Polynomial
    _v1_F _v3_variables)) : (PolynomialEq _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image
    _v5_degree (mul _v1_F _v2_ring _v3_variables _v6_first _v7_second)) (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F
    _v2_ring _v3_variables _v4_image _v5_degree _v6_first) _v7_second)) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (PolynomialEq _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v8_degree (mul _v1_F
    _v2_ring _v3_variables _v6_first _v7_second)) (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables
    _v4_image _v8_degree _v6_first) _v7_second))) (polynomialEq_refl _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring
    _v3_variables _v6_first _v7_second)) (fun (_v9_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun
    (_v10_previous : (PolynomialEq _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v9_degree
    (mul _v1_F _v2_ring _v3_variables _v6_first _v7_second)) (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring
    _v3_variables _v4_image _v9_degree _v6_first) _v7_second))) => (polynomialEq_trans _v1_F _v2_ring _v3_variables (mul _v1_F
    _v2_ring _v3_variables _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v9_degree (mul _v1_F _v2_ring
    _v3_variables _v6_first _v7_second))) (mul _v1_F _v2_ring _v3_variables _v4_image (mul _v1_F _v2_ring _v3_variables
    (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v9_degree _v6_first) _v7_second)) (mul _v1_F _v2_ring _v3_variables
    (mul _v1_F _v2_ring _v3_variables _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v9_degree _v6_first))
    _v7_second) (mul_congr _v1_F _v2_ring _v3_variables _v4_image _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image
    _v9_degree (mul _v1_F _v2_ring _v3_variables _v6_first _v7_second)) (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F
    _v2_ring _v3_variables _v4_image _v9_degree _v6_first) _v7_second) (polynomialEq_refl _v1_F _v2_ring _v3_variables _v4_image)
    _v10_previous) (polynomialEq_symm _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring
    _v3_variables _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v9_degree _v6_first)) _v7_second) (mul _v1_F
    _v2_ring _v3_variables _v4_image (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image
    _v9_degree _v6_first) _v7_second)) (mul_assoc _v1_F _v2_ring _v3_variables _v4_image (scaleByPowers _v1_F _v2_ring
    _v3_variables _v4_image _v9_degree _v6_first) _v7_second))))) _v5_degree)

theorem scale_product (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_image : (Polynomial _v1_F _v3_variables)) (_v5_degree :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_secondDegree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v7_first : (Polynomial _v1_F _v3_variables)) (_v8_second : (Polynomial _v1_F _v3_variables)) : (PolynomialEq _v1_F _v2_ring
    _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image (rdpc.MatrixMultiplicationExponent.FiniteData.add
    _v5_degree _v6_secondDegree) (mul _v1_F _v2_ring _v3_variables _v7_first _v8_second)) (mul _v1_F _v2_ring _v3_variables
    (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first) (scaleByPowers _v1_F _v2_ring _v3_variables
    _v4_image _v6_secondDegree _v8_second))) :=
  (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (PolynomialEq _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_degree _v9_degree) (mul _v1_F _v2_ring _v3_variables _v7_first
    _v8_second)) (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first)
    (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v9_degree _v8_second)))) (scale_product_left _v1_F _v2_ring
    _v3_variables _v4_image _v5_degree _v7_first _v8_second) (fun (_v10_degree : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => (fun (_v11_previous : (PolynomialEq _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_degree _v10_degree) (mul _v1_F _v2_ring _v3_variables _v7_first
    _v8_second)) (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first)
    (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v10_degree _v8_second)))) => (polynomialEq_trans _v1_F _v2_ring
    _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_degree _v10_degree) (mul _v1_F _v2_ring _v3_variables _v7_first
    _v8_second))) (mul _v1_F _v2_ring _v3_variables _v4_image (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring
    _v3_variables _v4_image _v5_degree _v7_first) (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v10_degree _v8_second)))
    (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first) (mul _v1_F
    _v2_ring _v3_variables _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v10_degree _v8_second))) (mul_congr
    _v1_F _v2_ring _v3_variables _v4_image _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image
    (rdpc.MatrixMultiplicationExponent.FiniteData.add _v5_degree _v10_degree) (mul _v1_F _v2_ring _v3_variables _v7_first
    _v8_second)) (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first)
    (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v10_degree _v8_second)) (polynomialEq_refl _v1_F _v2_ring _v3_variables
    _v4_image) _v11_previous) (polynomialEq_trans _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_image (mul
    _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first) (scaleByPowers _v1_F
    _v2_ring _v3_variables _v4_image _v10_degree _v8_second))) (mul _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables
    (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first) _v4_image) (scaleByPowers _v1_F _v2_ring
    _v3_variables _v4_image _v10_degree _v8_second)) (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables
    _v4_image _v5_degree _v7_first) (mul _v1_F _v2_ring _v3_variables _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables
    _v4_image _v10_degree _v8_second))) (polynomialEq_trans _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables
    _v4_image (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first)
    (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v10_degree _v8_second))) (mul _v1_F _v2_ring _v3_variables (mul _v1_F
    _v2_ring _v3_variables _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first)) (scaleByPowers
    _v1_F _v2_ring _v3_variables _v4_image _v10_degree _v8_second)) (mul _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring
    _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first) _v4_image) (scaleByPowers _v1_F
    _v2_ring _v3_variables _v4_image _v10_degree _v8_second)) (polynomialEq_symm _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring
    _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree
    _v7_first)) (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v10_degree _v8_second)) (mul _v1_F _v2_ring _v3_variables
    _v4_image (mul _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first)
    (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v10_degree _v8_second))) (mul_assoc _v1_F _v2_ring _v3_variables
    _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first) (scaleByPowers _v1_F _v2_ring
    _v3_variables _v4_image _v10_degree _v8_second))) (mul_congr _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables
    _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first)) (mul _v1_F _v2_ring _v3_variables
    (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first) _v4_image) (scaleByPowers _v1_F _v2_ring
    _v3_variables _v4_image _v10_degree _v8_second) (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v10_degree _v8_second)
    (mul_comm _v1_F _v2_ring _v3_variables _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree _v7_first))
    (polynomialEq_refl _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v10_degree
    _v8_second)))) (mul_assoc _v1_F _v2_ring _v3_variables (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v5_degree
    _v7_first) _v4_image (scaleByPowers _v1_F _v2_ring _v3_variables _v4_image _v10_degree _v8_second)))))) _v6_secondDegree)

theorem applyMonomial_product (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_sourceVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_targetVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v4_targetVariables) _v3_sourceVariables)) (_v6_exponents : (Monomial _v3_sourceVariables))
    (_v7_otherExponents : (Monomial _v3_sourceVariables)) (_v8_first : (Polynomial _v1_F _v4_targetVariables)) (_v9_second :
    (Polynomial _v1_F _v4_targetVariables)) : (PolynomialEq _v1_F _v2_ring _v4_targetVariables (applyMonomial _v1_F _v2_ring
    _v3_sourceVariables _v4_targetVariables _v5_images (addMonomial _v3_sourceVariables _v6_exponents _v7_otherExponents) (mul
    _v1_F _v2_ring _v4_targetVariables _v8_first _v9_second)) (mul _v1_F _v2_ring _v4_targetVariables (applyMonomial _v1_F
    _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v6_exponents _v8_first) (applyMonomial _v1_F _v2_ring
    _v3_sourceVariables _v4_targetVariables _v5_images _v7_otherExponents _v9_second))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v11_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables) _v10_width)),
    ((∀ (_v12_firstPowers : (Monomial _v10_width)), ((∀ (_v13_secondPowers : (Monomial _v10_width)), ((∀ (_v14_first : (Polynomial
    _v1_F _v4_targetVariables)), ((∀ (_v15_second : (Polynomial _v1_F _v4_targetVariables)), (PolynomialEq _v1_F _v2_ring
    _v4_targetVariables (applyMonomial _v1_F _v2_ring _v10_width _v4_targetVariables _v11_images (addMonomial _v10_width
    _v12_firstPowers _v13_secondPowers) (mul _v1_F _v2_ring _v4_targetVariables _v14_first _v15_second)) (mul _v1_F _v2_ring
    _v4_targetVariables (applyMonomial _v1_F _v2_ring _v10_width _v4_targetVariables _v11_images _v12_firstPowers _v14_first)
    (applyMonomial _v1_F _v2_ring _v10_width _v4_targetVariables _v11_images _v13_secondPowers _v15_second)))) : Prop)) : Prop)) :
    Prop)) : Prop)) : Prop)) (fun (_v16_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F
    _v4_targetVariables) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v17_firstPowers : (Monomial
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v18_secondPowers : (Monomial
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v19_first : (Polynomial _v1_F _v4_targetVariables)) => (fun
    (_v20_second : (Polynomial _v1_F _v4_targetVariables)) => (polynomialEq_refl _v1_F _v2_ring _v4_targetVariables (mul _v1_F
    _v2_ring _v4_targetVariables _v19_first _v20_second))))))) (fun (_v21_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v27_previous : ((∀ (_v22_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables) _v21_width)), ((∀ (_v23_firstPowers
    : (Monomial _v21_width)), ((∀ (_v24_secondPowers : (Monomial _v21_width)), ((∀ (_v25_first : (Polynomial _v1_F
    _v4_targetVariables)), ((∀ (_v26_second : (Polynomial _v1_F _v4_targetVariables)), (PolynomialEq _v1_F _v2_ring
    _v4_targetVariables (applyMonomial _v1_F _v2_ring _v21_width _v4_targetVariables _v22_images (addMonomial _v21_width
    _v23_firstPowers _v24_secondPowers) (mul _v1_F _v2_ring _v4_targetVariables _v25_first _v26_second)) (mul _v1_F _v2_ring
    _v4_targetVariables (applyMonomial _v1_F _v2_ring _v21_width _v4_targetVariables _v22_images _v23_firstPowers _v25_first)
    (applyMonomial _v1_F _v2_ring _v21_width _v4_targetVariables _v22_images _v24_secondPowers _v26_second)))) : Prop)) : Prop)) :
    Prop)) : Prop)) : Prop)) => (fun (_v28_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F
    _v4_targetVariables) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_width))) => (fun (_v29_firstPowers :
    (Monomial (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_width))) => (fun (_v30_secondPowers : (Monomial
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_width))) => (fun (_v31_first : (Polynomial _v1_F
    _v4_targetVariables)) => (fun (_v32_second : (Polynomial _v1_F _v4_targetVariables)) => (polynomialEq_trans _v1_F _v2_ring
    _v4_targetVariables (applyMonomial _v1_F _v2_ring _v21_width _v4_targetVariables (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v28_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v33_index))) (addMonomial _v21_width (fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v29_firstPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v34_index))) (fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v30_secondPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v35_index)))) (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v29_firstPowers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v21_width)) (_v30_secondPowers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width))) (mul _v1_F _v2_ring
    _v4_targetVariables _v31_first _v32_second))) (applyMonomial _v1_F _v2_ring _v21_width _v4_targetVariables (fun (_v36_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v28_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v36_index))) (addMonomial _v21_width (fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v29_firstPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v37_index))) (fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v30_secondPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v38_index)))) (mul _v1_F _v2_ring _v4_targetVariables
    (scaleByPowers _v1_F _v2_ring _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v21_width)) (_v29_firstPowers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v31_first) (scaleByPowers
    _v1_F _v2_ring _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width))
    (_v30_secondPowers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v32_second))) (mul _v1_F _v2_ring
    _v4_targetVariables (applyMonomial _v1_F _v2_ring _v21_width _v4_targetVariables (fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v28_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v39_index))) (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v29_firstPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v40_index))) (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) (_v29_firstPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v31_first)) (applyMonomial _v1_F _v2_ring _v21_width
    _v4_targetVariables (fun (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v28_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v41_index))) (fun (_v42_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v30_secondPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v42_index))) (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) (_v30_secondPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v32_second))) (applyMonomial_congr_accumulator _v1_F
    _v2_ring _v21_width _v4_targetVariables (fun (_v43_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) =>
    (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v43_index))) (addMonomial _v21_width (fun
    (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v29_firstPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v44_index))) (fun (_v45_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v30_secondPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v45_index)))) (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width))
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (_v29_firstPowers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v21_width)) (_v30_secondPowers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width))) (mul _v1_F _v2_ring
    _v4_targetVariables _v31_first _v32_second)) (mul _v1_F _v2_ring _v4_targetVariables (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) (_v29_firstPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v31_first) (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) (_v30_secondPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v32_second)) (scale_product _v1_F _v2_ring
    _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) (_v29_firstPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) (_v30_secondPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v31_first _v32_second)) (_v27_previous (fun (_v46_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v28_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v46_index))) (fun (_v47_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v29_firstPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v47_index))) (fun (_v48_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v30_secondPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v48_index))) (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) (_v29_firstPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v31_first) (scaleByPowers _v1_F _v2_ring
    _v4_targetVariables (_v28_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) (_v30_secondPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v32_second)))))))))) _v3_sourceVariables) _v5_images
    _v6_exponents _v7_otherExponents _v8_first _v9_second)

theorem applyMonomial_zero (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_sourceVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_targetVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v4_targetVariables) _v3_sourceVariables)) (_v6_exponents : (Monomial _v3_sourceVariables)) (_v7_initial :
    (Polynomial _v1_F _v4_targetVariables)) (_v9_zeroPowers : ((∀ (_v8_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v3_sourceVariables)), ((_v6_exponents _v8_index) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) :
    ((applyMonomial _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v6_exponents _v7_initial) = _v7_initial) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v10_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v11_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables) _v10_width)),
    ((∀ (_v12_powers : (Monomial _v10_width)), ((∀ (_v13_initial : (Polynomial _v1_F _v4_targetVariables)), ((∀ (_v15_zeroPowers :
    ((∀ (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v10_width)), ((_v12_powers _v14_index) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)), ((applyMonomial _v1_F _v2_ring _v10_width
    _v4_targetVariables _v11_images _v12_powers _v13_initial) = _v13_initial)) : Prop)) : Prop)) : Prop)) : Prop)) (fun
    (_v16_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v17_powers : (Monomial
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v18_initial : (Polynomial _v1_F _v4_targetVariables)) =>
    (fun (_v20_zeroPowers : ((∀ (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)), ((_v17_powers _v19_index) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) => rfl)))) (fun (_v21_width :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v27_previous : ((∀ (_v22_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables) _v21_width)), ((∀ (_v23_powers :
    (Monomial _v21_width)), ((∀ (_v24_initial : (Polynomial _v1_F _v4_targetVariables)), ((∀ (_v26_zeroPowers : ((∀ (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)), ((_v23_powers _v25_index) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)), ((applyMonomial _v1_F _v2_ring _v21_width
    _v4_targetVariables _v22_images _v23_powers _v24_initial) = _v24_initial)) : Prop)) : Prop)) : Prop)) : Prop)) => (fun
    (_v28_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_targetVariables)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_width))) => (fun (_v29_powers : (Monomial
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_width))) => (fun (_v30_initial : (Polynomial _v1_F
    _v4_targetVariables)) => (fun (_v32_zeroPowers : ((∀ (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v21_width))), ((_v29_powers _v31_index) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v33_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((applyMonomial _v1_F _v2_ring _v21_width _v4_targetVariables (fun
    (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v28_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v34_index))) (fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v29_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v35_index)))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v36_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (Polynomial _v1_F _v4_targetVariables)) _v30_initial (fun
    (_v37_priorExponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v38_powered : (Polynomial _v1_F
    _v4_targetVariables)) => (mul _v1_F _v2_ring _v4_targetVariables (_v28_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) _v38_powered))) _v33_endpoint)) = _v30_initial))
    (_v27_previous (fun (_v39_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v28_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v39_index))) (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v29_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v40_index))) _v30_initial (fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v21_width)) => (_v32_zeroPowers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v21_width _v41_index)))) (_v29_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v29_powers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v21_width)) (fun (_v42_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v42_endpoint (_v29_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v21_width)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v32_zeroPowers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v21_width)))))))))) _v3_sourceVariables) _v5_images _v6_exponents _v7_initial _v9_zeroPowers)

def monomialImage (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_sourceVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_targetVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v4_targetVariables) _v3_sourceVariables)) (_v6_exponents : (Monomial _v3_sourceVariables)) (_v7_scalar :
    _v1_F) : (Polynomial _v1_F _v4_targetVariables) :=
  (applyMonomial _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v6_exponents (constant _v1_F _v2_ring _v4_targetVariables _v7_scalar))

theorem coefficient_monomial_image (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_sourceVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_targetVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v4_targetVariables) _v3_sourceVariables)) (_v6_exponents : (Monomial _v3_sourceVariables)) (_v7_scalar :
    _v1_F) (_v8_target : (Monomial _v4_targetVariables)) : ((coefficient _v1_F _v2_ring _v4_targetVariables (monomialImage _v1_F
    _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v6_exponents _v7_scalar) _v8_target) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_scalar ((fun (_v9_monomial : (Monomial
    _v3_sourceVariables)) => (coefficient _v1_F _v2_ring _v4_targetVariables (applyMonomial _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images _v9_monomial (constant _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v8_target)) _v6_exponents))) :=
  (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v4_targetVariables (mul _v1_F _v2_ring _v4_targetVariables (applyMonomial _v1_F
    _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v6_exponents (constant _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (constant _v1_F _v2_ring _v4_targetVariables
    _v7_scalar)) _v8_target) (fun (_v10_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v4_targetVariables
    (monomialImage _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v6_exponents _v7_scalar) _v8_target)
    _v10_endpoint)) ((@Eq.ndrec (Polynomial _v1_F _v4_targetVariables) (applyMonomial _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images (zeroMonomial _v3_sourceVariables) (constant _v1_F _v2_ring _v4_targetVariables _v7_scalar))
    (fun (_v11_endpoint : (Polynomial _v1_F _v4_targetVariables)) => (PolynomialEq _v1_F _v2_ring _v4_targetVariables
    (monomialImage _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v6_exponents _v7_scalar) (mul _v1_F _v2_ring
    _v4_targetVariables (applyMonomial _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v6_exponents (constant
    _v1_F _v2_ring _v4_targetVariables (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v11_endpoint)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) _v7_scalar) (fun (_v12_endpoint : _v1_F) => (PolynomialEq
    _v1_F _v2_ring _v4_targetVariables (applyMonomial _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images
    _v6_exponents (constant _v1_F _v2_ring _v4_targetVariables _v12_endpoint)) (mul _v1_F _v2_ring _v4_targetVariables
    (applyMonomial _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v6_exponents (constant _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (applyMonomial _v1_F _v2_ring
    _v3_sourceVariables _v4_targetVariables _v5_images (zeroMonomial _v3_sourceVariables) (constant _v1_F _v2_ring
    _v4_targetVariables _v7_scalar))))) (applyMonomial_product _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images
    _v6_exponents (zeroMonomial _v3_sourceVariables) (constant _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (constant _v1_F _v2_ring _v4_targetVariables
    _v7_scalar)) _v7_scalar (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F _v2_ring _v7_scalar)) (constant _v1_F
    _v2_ring _v4_targetVariables _v7_scalar) (applyMonomial_zero _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images
    (zeroMonomial _v3_sourceVariables) (constant _v1_F _v2_ring _v4_targetVariables _v7_scalar) (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceVariables)) => rfl))) _v8_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v7_scalar (coefficient _v1_F _v2_ring _v4_targetVariables
    (applyMonomial _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v6_exponents (constant _v1_F _v2_ring
    _v4_targetVariables (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v8_target))
    (coefficient_scalar_product _v1_F _v2_ring _v4_targetVariables (applyMonomial _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images _v6_exponents (constant _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v7_scalar _v8_target))

def sumTerms (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_variables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_terms :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v3_variables) _v4_count)) : (Polynomial _v1_F
    _v3_variables) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v6_termWidth :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (∀ (_v7_termValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v3_variables) _v6_termWidth)), (Polynomial _v1_F _v3_variables))) (fun (_v8_emptyTerms :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v3_variables)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fromTerms _v1_F _v3_variables
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v9_emptyIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (Monomial
    _v3_variables) _v9_emptyIndex)) (fun (_v10_emptyIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim _v1_F
    _v10_emptyIndex)))) (fun (_v11_previousWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v13_sumTail : (∀
    (_v12_termValues : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v3_variables) _v11_previousWidth)),
    (Polynomial _v1_F _v3_variables))) => (fun (_v14_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F
    _v3_variables) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v11_previousWidth))) => (add _v1_F _v2_ring
    _v3_variables (_v14_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v11_previousWidth)) (_v13_sumTail (fun
    (_v15_previousTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v11_previousWidth)) => (_v14_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v11_previousWidth _v15_previousTerm)))))))) _v4_count) _v5_terms)

theorem sumTerms_coefficient (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial
    _v1_F _v3_variables) _v4_count)) (_v6_exponents : (Monomial _v3_variables)) : ((coefficient _v1_F _v2_ring _v3_variables
    (sumTerms _v1_F _v2_ring _v3_variables _v4_count _v5_terms) _v6_exponents) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_count (fun (_v7_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_count)) => (coefficient _v1_F _v2_ring _v3_variables (_v5_terms
    _v7_index) _v6_exponents)))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v8_count : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v9_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v3_variables) _v8_count)),
    ((coefficient _v1_F _v2_ring _v3_variables (sumTerms _v1_F _v2_ring _v3_variables _v8_count _v9_terms) _v6_exponents) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v8_count (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v8_count)) => (coefficient _v1_F _v2_ring _v3_variables (_v9_terms
    _v10_index) _v6_exponents))))) : Prop)) (fun (_v11_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial
    _v1_F _v3_variables) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => rfl) (fun (_v12_count :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v15_previous : ((∀ (_v13_terms :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v3_variables) _v12_count)), ((coefficient _v1_F
    _v2_ring _v3_variables (sumTerms _v1_F _v2_ring _v3_variables _v12_count _v13_terms) _v6_exponents) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v12_count (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_count)) => (coefficient _v1_F _v2_ring _v3_variables (_v13_terms
    _v14_index) _v6_exponents))))) : Prop)) => (fun (_v16_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial
    _v1_F _v3_variables) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v12_count))) => (@Eq.ndrec _v1_F (coefficient
    _v1_F _v2_ring _v3_variables (sumTerms _v1_F _v2_ring _v3_variables _v12_count (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_count)) => (_v16_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_count _v17_index)))) _v6_exponents) (fun (_v18_endpoint : _v1_F)
    => ((coefficient _v1_F _v2_ring _v3_variables (add _v1_F _v2_ring _v3_variables (_v16_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_count)) (sumTerms _v1_F _v2_ring _v3_variables _v12_count (fun
    (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_count)) => (_v16_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_count _v19_index))))) _v6_exponents) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_variables (_v16_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_count)) _v6_exponents) _v18_endpoint))) (coefficient_add _v1_F
    _v2_ring _v3_variables (_v16_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v12_count)) (sumTerms _v1_F
    _v2_ring _v3_variables _v12_count (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_count)) =>
    (_v16_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_count _v20_index)))) _v6_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v12_count (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_count)) => (coefficient _v1_F _v2_ring _v3_variables ((fun (_v22_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_count)) => (_v16_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_count _v22_index))) _v21_index) _v6_exponents))) (_v15_previous
    (fun (_v23_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_count)) => (_v16_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v12_count _v23_index)))))))) _v4_count) _v5_terms)

theorem substitute_coefficient_weight (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_sourceVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_targetVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v4_targetVariables) _v3_sourceVariables)) (_v6_polynomial : (Polynomial _v1_F _v3_sourceVariables))
    (_v7_target : (Monomial _v4_targetVariables)) : ((coefficient _v1_F _v2_ring _v4_targetVariables (substitute _v1_F _v2_ring
    _v3_sourceVariables _v4_targetVariables _v5_images _v6_polynomial) _v7_target) = (coefficientWeight _v1_F _v2_ring
    _v3_sourceVariables _v6_polynomial (fun (_v8_monomial : (Monomial _v3_sourceVariables)) => (coefficient _v1_F _v2_ring
    _v4_targetVariables (applyMonomial _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v8_monomial (constant
    _v1_F _v2_ring _v4_targetVariables (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v7_target)))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_sourceVariables
    _v6_polynomial) (fun (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_sourceVariables
    _v6_polynomial))) => (coefficient _v1_F _v2_ring _v4_targetVariables (monomialImage _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images ((termPowers _v1_F _v3_sourceVariables _v6_polynomial) _v9_index) ((termCoefficients _v1_F
    _v3_sourceVariables _v6_polynomial) _v9_index)) _v7_target))) (fun (_v10_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F
    _v2_ring _v4_targetVariables (substitute _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v6_polynomial)
    _v7_target) _v10_endpoint)) (sumTerms_coefficient _v1_F _v2_ring _v4_targetVariables (termCount _v1_F _v3_sourceVariables
    _v6_polynomial) (fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_sourceVariables
    _v6_polynomial))) => (monomialImage _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images ((termPowers _v1_F
    _v3_sourceVariables _v6_polynomial) _v11_index) ((termCoefficients _v1_F _v3_sourceVariables _v6_polynomial) _v11_index)))
    _v7_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_sourceVariables
    _v6_polynomial) (fun (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_sourceVariables
    _v6_polynomial))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_sourceVariables _v6_polynomial) _v12_index) ((fun (_v13_monomial : (Monomial _v3_sourceVariables)) => (coefficient _v1_F
    _v2_ring _v4_targetVariables (applyMonomial _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables _v5_images _v13_monomial
    (constant _v1_F _v2_ring _v4_targetVariables (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    _v7_target)) ((termPowers _v1_F _v3_sourceVariables _v6_polynomial) _v12_index)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_sourceVariables _v6_polynomial)
    (fun (_v14_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_sourceVariables _v6_polynomial))) =>
    (coefficient _v1_F _v2_ring _v4_targetVariables (monomialImage _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images ((termPowers _v1_F _v3_sourceVariables _v6_polynomial) _v14_index) ((termCoefficients _v1_F _v3_sourceVariables
    _v6_polynomial) _v14_index)) _v7_target)) (fun (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_sourceVariables _v6_polynomial))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_sourceVariables _v6_polynomial) _v15_index) ((fun (_v16_monomial : (Monomial
    _v3_sourceVariables)) => (coefficient _v1_F _v2_ring _v4_targetVariables (applyMonomial _v1_F _v2_ring _v3_sourceVariables
    _v4_targetVariables _v5_images _v16_monomial (constant _v1_F _v2_ring _v4_targetVariables
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v7_target)) ((termPowers _v1_F _v3_sourceVariables
    _v6_polynomial) _v15_index)))) (fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_sourceVariables _v6_polynomial))) => (coefficient_monomial_image _v1_F _v2_ring _v3_sourceVariables _v4_targetVariables
    _v5_images ((termPowers _v1_F _v3_sourceVariables _v6_polynomial) _v17_index) ((termCoefficients _v1_F _v3_sourceVariables
    _v6_polynomial) _v17_index) _v7_target))))

theorem substitute_congr (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_m : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m) _v3_n)) (_v6_imagesPrime :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m) _v3_n)) (_v7_left : (Polynomial _v1_F _v3_n))
    (_v8_right : (Polynomial _v1_F _v3_n)) (_v9_agreement : (PolynomialEq _v1_F _v2_ring _v3_n _v7_left _v8_right))
    (_v11_imageAgreement : ((∀ (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)), (PolynomialEq _v1_F
    _v2_ring _v4_m (_v5_images _v10_index) (_v6_imagesPrime _v10_index))) : Prop)) : (PolynomialEq _v1_F _v2_ring _v4_m
    (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v7_left) (substitute _v1_F _v2_ring _v3_n _v4_m _v6_imagesPrime _v8_right))
    :=
  (fun (_v12_target : (Monomial _v4_m)) => (@Eq.ndrec _v1_F (coefficientWeight _v1_F _v2_ring _v3_n _v8_right (fun (_v13_monomial
    : (Monomial _v3_n)) => (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m _v6_imagesPrime
    _v13_monomial (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    _v12_target))) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n
    _v4_m _v5_images _v7_left) _v12_target) _v14_endpoint)) (@Eq.ndrec _v1_F (coefficientWeight _v1_F _v2_ring _v3_n _v8_right
    (fun (_v15_monomial : (Monomial _v3_n)) => (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m
    _v5_images _v15_monomial (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    _v12_target))) (fun (_v16_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n
    _v4_m _v5_images _v7_left) _v12_target) _v16_endpoint)) (@Eq.ndrec _v1_F (coefficientWeight _v1_F _v2_ring _v3_n _v7_left (fun
    (_v17_monomial : (Monomial _v3_n)) => (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m _v5_images
    _v17_monomial (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    _v12_target))) (fun (_v18_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n
    _v4_m _v5_images _v7_left) _v12_target) _v18_endpoint)) (substitute_coefficient_weight _v1_F _v2_ring _v3_n _v4_m _v5_images
    _v7_left _v12_target) (coefficientWeight _v1_F _v2_ring _v3_n _v8_right (fun (_v19_monomial : (Monomial _v3_n)) =>
    (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m _v5_images _v19_monomial (constant _v1_F _v2_ring
    _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v12_target))) (coefficientWeight_congr _v1_F
    _v2_ring _v3_n _v7_left _v8_right _v9_agreement (fun (_v20_monomial : (Monomial _v3_n)) => (coefficient _v1_F _v2_ring _v4_m
    (applyMonomial _v1_F _v2_ring _v3_n _v4_m _v5_images _v20_monomial (constant _v1_F _v2_ring _v4_m
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v12_target)) (fun (_v21_first : (Monomial _v3_n)) =>
    (fun (_v22_second : (Monomial _v3_n)) => (fun (_v24_sameDegrees : ((∀ (_v23_coordinate :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)), ((_v21_first _v23_coordinate) = (_v22_second _v23_coordinate))) :
    Prop)) => ((applyMonomial_congr _v1_F _v2_ring _v3_n _v4_m _v5_images _v5_images (fun (_v25_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (polynomialEq_refl _v1_F _v2_ring _v4_m (_v5_images _v25_index)))
    _v21_first _v22_second _v24_sameDegrees (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)) (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))
    (polynomialEq_refl _v1_F _v2_ring _v4_m (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring)))) _v12_target)))))) (coefficientWeight _v1_F _v2_ring _v3_n _v8_right (fun (_v26_monomial : (Monomial _v3_n))
    => (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m _v6_imagesPrime _v26_monomial (constant _v1_F
    _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v12_target)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_n _v8_right) (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v8_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v8_right) _v27_index)
    ((fun (_v28_monomial : (Monomial _v3_n)) => (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m
    _v5_images _v28_monomial (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    _v12_target)) ((termPowers _v1_F _v3_n _v8_right) _v27_index)))) (fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v8_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v8_right) _v29_index)
    ((fun (_v30_monomial : (Monomial _v3_n)) => (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m
    _v6_imagesPrime _v30_monomial (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) _v12_target)) ((termPowers _v1_F _v3_n _v8_right) _v29_index)))) (fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v8_right))) => (@Eq.ndrec _v1_F ((fun (_v32_monomial
    : (Monomial _v3_n)) => (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m _v5_images _v32_monomial
    (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v12_target))
    ((termPowers _v1_F _v3_n _v8_right) _v31_index)) (fun (_v33_endpoint : _v1_F) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v8_right) _v31_index)
    ((fun (_v34_monomial : (Monomial _v3_n)) => (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m
    _v5_images _v34_monomial (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    _v12_target)) ((termPowers _v1_F _v3_n _v8_right) _v31_index))) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v8_right) _v31_index) _v33_endpoint))) rfl ((fun (_v35_monomial : (Monomial _v3_n))
    => (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m _v6_imagesPrime _v35_monomial (constant _v1_F
    _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v12_target)) ((termPowers _v1_F _v3_n
    _v8_right) _v31_index)) ((applyMonomial_congr _v1_F _v2_ring _v3_n _v4_m _v5_images _v6_imagesPrime _v11_imageAgreement
    ((termPowers _v1_F _v3_n _v8_right) _v31_index) ((termPowers _v1_F _v3_n _v8_right) _v31_index) (fun (_v36_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => rfl) (constant _v1_F _v2_ring _v4_m
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (constant _v1_F _v2_ring _v4_m
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (polynomialEq_refl _v1_F _v2_ring _v4_m (constant _v1_F
    _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))) _v12_target))))) (coefficient _v1_F
    _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v6_imagesPrime _v8_right) _v12_target) (@Eq.ndrec _v1_F (coefficient
    _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v6_imagesPrime _v8_right) _v12_target) (fun (_v37_endpoint :
    _v1_F) => (@Eq _v1_F _v37_endpoint (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v6_imagesPrime
    _v8_right) _v12_target))) rfl (coefficientWeight _v1_F _v2_ring _v3_n _v8_right (fun (_v38_monomial : (Monomial _v3_n)) =>
    (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m _v6_imagesPrime _v38_monomial (constant _v1_F
    _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v12_target)))
    (substitute_coefficient_weight _v1_F _v2_ring _v3_n _v4_m _v6_imagesPrime _v8_right _v12_target))))

theorem coefficient_times_fold (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_factor : (Polynomial _v1_F _v3_variables)) (_v5_count
    : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v3_variables) _v5_count)) (_v7_target : (Monomial _v3_variables)) : ((coefficient _v1_F _v2_ring
    _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_factor (sumTerms _v1_F _v2_ring _v3_variables _v5_count _v6_terms))
    _v7_target) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_count (fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_count)) => (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring
    _v3_variables _v4_factor (_v6_terms _v8_index)) _v7_target)))) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v9_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v10_terms : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v3_variables) _v9_length)),
    ((coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_factor (sumTerms _v1_F _v2_ring _v3_variables
    _v9_length _v10_terms)) _v7_target) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v9_length (fun
    (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v9_length)) => (coefficient _v1_F _v2_ring _v3_variables (mul
    _v1_F _v2_ring _v3_variables _v4_factor (_v10_terms _v11_index)) _v7_target))))) : Prop)) (fun (_v12_terms :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v3_variables)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_factor) (fun
    (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_variables _v4_factor))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F
    (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_factor (fromTerms _v1_F _v3_variables
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (Monomial
    _v3_variables) _v15_index)) (fun (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim _v1_F
    _v16_index)))) _v7_target) _v14_endpoint)) (coefficient_mul _v1_F _v2_ring _v3_variables _v4_factor (fromTerms _v1_F
    _v3_variables rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (Monomial _v3_variables) _v17_index)) (fun (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim _v1_F _v18_index))) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_const_zero _v1_F _v2_ring (termCount _v1_F _v3_variables _v4_factor))))
    (fun (_v19_length : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v22_previous : ((∀ (_v20_terms :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v3_variables) _v19_length)), ((coefficient _v1_F
    _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_factor (sumTerms _v1_F _v2_ring _v3_variables _v19_length
    _v20_terms)) _v7_target) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v19_length (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_length)) => (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F
    _v2_ring _v3_variables _v4_factor (_v20_terms _v21_index)) _v7_target))))) : Prop)) => (fun (_v23_terms :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v3_variables)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v19_length))) => (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring
    _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_factor (sumTerms _v1_F _v2_ring _v3_variables _v19_length (fun (_v24_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_length)) => (_v23_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v19_length _v24_index))))) _v7_target) (fun (_v25_endpoint : _v1_F)
    => ((coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_factor (add _v1_F _v2_ring _v3_variables
    (_v23_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v19_length)) (sumTerms _v1_F _v2_ring _v3_variables
    _v19_length (fun (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_length)) => (_v23_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v19_length _v26_index)))))) _v7_target) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F
    _v2_ring _v3_variables _v4_factor (_v23_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v19_length)))
    _v7_target) _v25_endpoint))) (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_variables (add _v1_F _v2_ring _v3_variables (mul
    _v1_F _v2_ring _v3_variables _v4_factor (_v23_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v19_length)))
    (mul _v1_F _v2_ring _v3_variables _v4_factor (sumTerms _v1_F _v2_ring _v3_variables _v19_length (fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_length)) => (_v23_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v19_length _v27_index)))))) _v7_target) (fun (_v28_endpoint : _v1_F)
    => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_factor (add _v1_F _v2_ring
    _v3_variables (_v23_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v19_length)) (sumTerms _v1_F _v2_ring
    _v3_variables _v19_length (fun (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_length)) => (_v23_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v19_length _v29_index)))))) _v7_target) _v28_endpoint)) ((mul_add
    _v1_F _v2_ring _v3_variables _v4_factor (_v23_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v19_length))
    (sumTerms _v1_F _v2_ring _v3_variables _v19_length (fun (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v19_length)) => (_v23_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v19_length _v30_index))))) _v7_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F
    _v2_ring _v3_variables _v4_factor (_v23_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v19_length)))
    _v7_target) (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_factor (sumTerms _v1_F _v2_ring
    _v3_variables _v19_length (fun (_v31_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_length)) => (_v23_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v19_length _v31_index))))) _v7_target)) (coefficient_add _v1_F
    _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables _v4_factor (_v23_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v19_length))) (mul _v1_F _v2_ring _v3_variables _v4_factor (sumTerms
    _v1_F _v2_ring _v3_variables _v19_length (fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_length)) =>
    (_v23_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v19_length _v32_index))))) _v7_target))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v19_length (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_length)) => (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F
    _v2_ring _v3_variables _v4_factor ((fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_length)) =>
    (_v23_terms (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v19_length _v34_index))) _v33_index)) _v7_target)))
    (_v22_previous (fun (_v35_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v19_length)) => (_v23_terms
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v19_length _v35_index)))))))) _v5_count) _v6_terms)

theorem coefficient_fold_product (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_variables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_firstCount :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_secondCount : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v6_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v3_variables) _v4_firstCount)) (_v7_right :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v3_variables) _v5_secondCount)) (_v8_target : (Monomial
    _v3_variables)) : ((coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables (sumTerms _v1_F _v2_ring
    _v3_variables _v4_firstCount _v6_left) (sumTerms _v1_F _v2_ring _v3_variables _v5_secondCount _v7_right)) _v8_target) =
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_firstCount (fun (_v9_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring _v5_secondCount (fun (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) =>
    (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables (_v6_left _v9_index) (_v7_right _v10_index))
    _v8_target)))))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_firstCount (fun (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F
    _v2_ring _v3_variables (sumTerms _v1_F _v2_ring _v3_variables _v5_secondCount _v7_right) (_v6_left _v11_index)) _v8_target)))
    (fun (_v12_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring _v3_variables
    (sumTerms _v1_F _v2_ring _v3_variables _v4_firstCount _v6_left) (sumTerms _v1_F _v2_ring _v3_variables _v5_secondCount
    _v7_right)) _v8_target) _v12_endpoint)) (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F _v2_ring
    _v3_variables (sumTerms _v1_F _v2_ring _v3_variables _v5_secondCount _v7_right) (sumTerms _v1_F _v2_ring _v3_variables
    _v4_firstCount _v6_left)) _v8_target) (fun (_v13_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_variables
    (mul _v1_F _v2_ring _v3_variables (sumTerms _v1_F _v2_ring _v3_variables _v4_firstCount _v6_left) (sumTerms _v1_F _v2_ring
    _v3_variables _v5_secondCount _v7_right)) _v8_target) _v13_endpoint)) ((mul_comm _v1_F _v2_ring _v3_variables (sumTerms _v1_F
    _v2_ring _v3_variables _v4_firstCount _v6_left) (sumTerms _v1_F _v2_ring _v3_variables _v5_secondCount _v7_right)) _v8_target)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_firstCount (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F
    _v2_ring _v3_variables (sumTerms _v1_F _v2_ring _v3_variables _v5_secondCount _v7_right) (_v6_left _v14_index)) _v8_target)))
    (coefficient_times_fold _v1_F _v2_ring _v3_variables (sumTerms _v1_F _v2_ring _v3_variables _v5_secondCount _v7_right)
    _v4_firstCount _v6_left _v8_target)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v4_firstCount (fun
    (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_secondCount (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F
    _v2_ring _v3_variables (_v6_left _v15_index) (_v7_right _v16_index)) _v8_target)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring _v4_firstCount (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F
    _v2_ring _v3_variables (sumTerms _v1_F _v2_ring _v3_variables _v5_secondCount _v7_right) (_v6_left _v17_index)) _v8_target))
    (fun (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_secondCount (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F
    _v2_ring _v3_variables (_v6_left _v18_index) (_v7_right _v19_index)) _v8_target)))) (fun (_v20_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v4_firstCount)) => (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring
    _v3_variables (mul _v1_F _v2_ring _v3_variables (_v6_left _v20_index) (sumTerms _v1_F _v2_ring _v3_variables _v5_secondCount
    _v7_right)) _v8_target) (fun (_v21_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_variables (mul _v1_F
    _v2_ring _v3_variables (sumTerms _v1_F _v2_ring _v3_variables _v5_secondCount _v7_right) (_v6_left _v20_index)) _v8_target)
    _v21_endpoint)) ((mul_comm _v1_F _v2_ring _v3_variables (sumTerms _v1_F _v2_ring _v3_variables _v5_secondCount _v7_right)
    (_v6_left _v20_index)) _v8_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring _v5_secondCount (fun
    (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v5_secondCount)) => (coefficient _v1_F _v2_ring _v3_variables
    (mul _v1_F _v2_ring _v3_variables (_v6_left _v20_index) (_v7_right _v22_index)) _v8_target))) (coefficient_times_fold _v1_F
    _v2_ring _v3_variables (_v6_left _v20_index) _v5_secondCount _v7_right _v8_target)))))

theorem substitute_mul (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_m : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m) _v3_n)) (_v6_left : (Polynomial _v1_F _v3_n))
    (_v7_right : (Polynomial _v1_F _v3_n)) : (PolynomialEq _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images
    (mul _v1_F _v2_ring _v3_n _v6_left _v7_right)) (mul _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images
    _v6_left) (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v7_right))) :=
  (fun (_v8_target : (Monomial _v4_m)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (termCount _v1_F _v3_n _v6_left) (fun (_v9_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v6_left))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v7_right) (fun
    (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (coefficient _v1_F
    _v2_ring _v4_m (mul _v1_F _v2_ring _v4_m ((fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v6_left))) => (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left) _v11_index)
    ((termCoefficients _v1_F _v3_n _v6_left) _v11_index))) _v9_index) ((fun (_v12_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (monomialImage _v1_F _v2_ring _v3_n
    _v4_m _v5_images ((termPowers _v1_F _v3_n _v7_right) _v12_index) ((termCoefficients _v1_F _v3_n _v7_right) _v12_index)))
    _v10_index)) _v8_target))))) (fun (_v13_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F
    _v2_ring _v3_n _v4_m _v5_images (mul _v1_F _v2_ring _v3_n _v6_left _v7_right)) _v8_target) _v13_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_left) (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v7_right) (fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (coefficient _v1_F _v2_ring _v4_m
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images (addMonomial _v3_n ((termPowers _v1_F _v3_n _v6_left) _v14_index)
    ((termPowers _v1_F _v3_n _v7_right) _v15_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_left) _v14_index) ((termCoefficients _v1_F _v3_n _v7_right) _v15_index))) _v8_target)))))
    (fun (_v16_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images
    (mul _v1_F _v2_ring _v3_n _v6_left _v7_right)) _v8_target) _v16_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right)) (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v6_left) (termCount _v1_F _v3_n _v7_right)))) => (coefficient _v1_F _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m
    _v5_images (addMonomial _v3_n ((termPowers _v1_F _v3_n _v6_left) (PSigma.fst ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n
    _v7_right))) _v17_index))) ((termPowers _v1_F _v3_n _v7_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n
    _v7_right))) _v17_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n
    _v6_left) (PSigma.fst ((PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n
    _v6_left) (termCount _v1_F _v3_n _v7_right))) _v17_index))) ((termCoefficients _v1_F _v3_n _v7_right) (PSigma.snd ((PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n
    _v7_right))) _v17_index))))) _v8_target))) (fun (_v18_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v4_m
    (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images (mul _v1_F _v2_ring _v3_n _v6_left _v7_right)) _v8_target) _v18_endpoint))
    (sumTerms_coefficient _v1_F _v2_ring _v4_m (termCount _v1_F _v3_n (mul _v1_F _v2_ring _v3_n _v6_left _v7_right)) (fun
    (_v19_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n (mul _v1_F _v2_ring _v3_n _v6_left
    _v7_right)))) => (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n (mul _v1_F _v2_ring _v3_n
    _v6_left _v7_right)) _v19_index) ((termCoefficients _v1_F _v3_n (mul _v1_F _v2_ring _v3_n _v6_left _v7_right)) _v19_index)))
    _v8_target) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_left) (fun
    (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v7_right) (fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (coefficient _v1_F _v2_ring _v4_m
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images (addMonomial _v3_n ((termPowers _v1_F _v3_n _v6_left) _v20_index)
    ((termPowers _v1_F _v3_n _v7_right) _v21_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_left) _v20_index) ((termCoefficients _v1_F _v3_n _v7_right) _v21_index))) _v8_target)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.ProductSums.sum_flat_product_rows _v1_F _v2_ring (termCount _v1_F _v3_n
    _v6_left) (termCount _v1_F _v3_n _v7_right) (fun (_v22_left : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v6_left))) => (fun (_v23_right : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v7_right))) => (coefficient _v1_F _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images (addMonomial _v3_n
    ((termPowers _v1_F _v3_n _v6_left) _v22_left) ((termPowers _v1_F _v3_n _v7_right) _v23_right))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_left) _v22_left)
    ((termCoefficients _v1_F _v3_n _v7_right) _v23_right))) _v8_target))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum
    _v1_F _v2_ring (termCount _v1_F _v3_n _v6_left) (fun (_v24_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v6_left))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F
    _v3_n _v7_right) (fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) =>
    (coefficient _v1_F _v2_ring _v4_m (mul _v1_F _v2_ring _v4_m ((fun (_v26_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) => (monomialImage _v1_F _v2_ring _v3_n
    _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left) _v26_index) ((termCoefficients _v1_F _v3_n _v6_left) _v26_index)))
    _v24_index) ((fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) =>
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v7_right) _v27_index) ((termCoefficients _v1_F
    _v3_n _v7_right) _v27_index))) _v25_index)) _v8_target))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring (termCount _v1_F _v3_n _v6_left) (fun (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v6_left))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n
    _v7_right) (fun (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) =>
    (coefficient _v1_F _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images (addMonomial _v3_n ((termPowers _v1_F
    _v3_n _v6_left) _v28_index) ((termPowers _v1_F _v3_n _v7_right) _v29_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_left) _v28_index)
    ((termCoefficients _v1_F _v3_n _v7_right) _v29_index))) _v8_target)))) (fun (_v30_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v7_right) (fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (coefficient _v1_F _v2_ring _v4_m
    (mul _v1_F _v2_ring _v4_m ((fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v6_left))) => (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left) _v32_index)
    ((termCoefficients _v1_F _v3_n _v6_left) _v32_index))) _v30_index) ((fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (monomialImage _v1_F _v2_ring _v3_n
    _v4_m _v5_images ((termPowers _v1_F _v3_n _v7_right) _v33_index) ((termCoefficients _v1_F _v3_n _v7_right) _v33_index)))
    _v31_index)) _v8_target)))) (fun (_v34_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v6_left))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_n _v7_right)
    (fun (_v35_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (coefficient _v1_F
    _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images (addMonomial _v3_n ((termPowers _v1_F _v3_n _v6_left)
    _v34_index) ((termPowers _v1_F _v3_n _v7_right) _v35_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v6_left) _v34_index) ((termCoefficients _v1_F _v3_n _v7_right) _v35_index)))
    _v8_target)) (fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) =>
    (coefficient _v1_F _v2_ring _v4_m (mul _v1_F _v2_ring _v4_m ((fun (_v37_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) => (monomialImage _v1_F _v2_ring _v3_n
    _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left) _v37_index) ((termCoefficients _v1_F _v3_n _v6_left) _v37_index)))
    _v34_index) ((fun (_v38_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) =>
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v7_right) _v38_index) ((termCoefficients _v1_F
    _v3_n _v7_right) _v38_index))) _v36_index)) _v8_target)) (fun (_v39_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v7_right))) => ((applyMonomial_product _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n
    _v6_left) _v34_index) ((termPowers _v1_F _v3_n _v7_right) _v39_index) (constant _v1_F _v2_ring _v4_m ((termCoefficients _v1_F
    _v3_n _v6_left) _v34_index)) (constant _v1_F _v2_ring _v4_m ((termCoefficients _v1_F _v3_n _v7_right) _v39_index)))
    _v8_target)))))) (coefficient _v1_F _v2_ring _v4_m (mul _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images
    _v6_left) (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v7_right)) _v8_target) (@Eq.ndrec _v1_F (coefficient _v1_F
    _v2_ring _v4_m (mul _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v6_left) (substitute _v1_F
    _v2_ring _v3_n _v4_m _v5_images _v7_right)) _v8_target) (fun (_v40_endpoint : _v1_F) => (@Eq _v1_F _v40_endpoint (coefficient
    _v1_F _v2_ring _v4_m (mul _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v6_left) (substitute _v1_F
    _v2_ring _v3_n _v4_m _v5_images _v7_right)) _v8_target))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_n _v6_left) (fun (_v41_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v6_left))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n
    _v7_right) (fun (_v42_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) =>
    (coefficient _v1_F _v2_ring _v4_m (mul _v1_F _v2_ring _v4_m ((fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) => (monomialImage _v1_F _v2_ring _v3_n
    _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left) _v43_index) ((termCoefficients _v1_F _v3_n _v6_left) _v43_index)))
    _v41_index) ((fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) =>
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v7_right) _v44_index) ((termCoefficients _v1_F
    _v3_n _v7_right) _v44_index))) _v42_index)) _v8_target))))) (coefficient_fold_product _v1_F _v2_ring _v4_m (termCount _v1_F
    _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right) (fun (_v45_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v6_left))) => (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left)
    _v45_index) ((termCoefficients _v1_F _v3_n _v6_left) _v45_index))) (fun (_v46_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (monomialImage _v1_F _v2_ring _v3_n
    _v4_m _v5_images ((termPowers _v1_F _v3_n _v7_right) _v46_index) ((termCoefficients _v1_F _v3_n _v7_right) _v46_index)))
    _v8_target))))

theorem applyMonomial_single (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F))
    (_v3_sourceVariables : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_selected :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceVariables)) (_v5_targetVariables :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v6_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array
    (Polynomial _v1_F _v5_targetVariables) _v3_sourceVariables)) (_v7_exponents : (Monomial _v3_sourceVariables)) (_v8_initial :
    (Polynomial _v1_F _v5_targetVariables)) (_v9_atIndex : ((_v7_exponents _v4_selected) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    (_v11_elsewhere : ((∀ (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_sourceVariables)), (((((_v10_index =
    _v4_selected) → False) : Prop) → ((_v7_exponents _v10_index) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :
    Prop)) : Prop)) : ((applyMonomial _v1_F _v2_ring _v3_sourceVariables _v5_targetVariables _v6_images _v7_exponents _v8_initial)
    = (mul _v1_F _v2_ring _v5_targetVariables (_v6_images _v4_selected) _v8_initial)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.Fin.rec (fun (_v12_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_width)) => ((∀ (_v14_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v5_targetVariables) _v12_width)), ((∀ (_v15_powers :
    (Monomial _v12_width)), ((∀ (_v16_initial : (Polynomial _v1_F _v5_targetVariables)), ((∀ (_v17_atIndex : ((_v15_powers
    _v13_index) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))),
    ((∀ (_v19_elsewhere : ((∀ (_v18_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v12_width)), (((((_v18_index =
    _v13_index) → False) : Prop) → ((_v15_powers _v18_index) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) :
    Prop)), ((applyMonomial _v1_F _v2_ring _v12_width _v5_targetVariables _v14_images _v15_powers _v16_initial) = (mul _v1_F
    _v2_ring _v5_targetVariables (_v14_images _v13_index) _v16_initial))) : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) (fun
    (_v20_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v21_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v5_targetVariables)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_width))) => (fun (_v22_powers : (Monomial
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_width))) => (fun (_v23_initial : (Polynomial _v1_F
    _v5_targetVariables)) => (fun (_v24_atIndex : ((_v22_powers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v20_width)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    => (fun (_v26_elsewhere : ((∀ (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_width))), (((((_v25_index =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_width)) → False) : Prop) → ((_v22_powers _v25_index) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v27_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((applyMonomial _v1_F _v2_ring _v20_width _v5_targetVariables (fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v20_width)) => (_v21_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_width _v28_index))) (fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v20_width)) => (_v22_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_width _v29_index)))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v30_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (Polynomial _v1_F _v5_targetVariables)) _v23_initial (fun
    (_v31_priorExponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v32_powered : (Polynomial _v1_F
    _v5_targetVariables)) => (mul _v1_F _v2_ring _v5_targetVariables (_v21_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_width)) _v32_powered))) _v27_endpoint)) = (mul _v1_F _v2_ring
    _v5_targetVariables (_v21_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_width)) _v23_initial)))
    (applyMonomial_zero _v1_F _v2_ring _v20_width _v5_targetVariables (fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v20_width)) => (_v21_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_width _v33_index))) (fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v20_width)) => (_v22_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_width _v34_index))) (mul _v1_F _v2_ring _v5_targetVariables
    (_v21_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_width)) _v23_initial) (fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v20_width)) => (_v26_elsewhere
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_width _v35_index) (fun (_v36_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_width _v35_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_width))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v20_width _v35_index (@Eq.ndrec
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_width))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_width _v35_index) (fun (_v37_endpoint :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_width))) => (@Eq
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v20_width))
    _v37_endpoint (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v20_width _v35_index))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_width) _v36_equal)))))) (_v22_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_width)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v22_powers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v20_width)) (fun (_v38_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v38_endpoint (_v22_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v20_width)))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    _v24_atIndex)))))))) (fun (_v39_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v40_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)) => (fun (_v47_previous : ((∀ (_v41_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v5_targetVariables) _v39_width)), ((∀ (_v42_powers :
    (Monomial _v39_width)), ((∀ (_v43_initial : (Polynomial _v1_F _v5_targetVariables)), ((∀ (_v44_atIndex : ((_v42_powers
    _v40_index) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))),
    ((∀ (_v46_elsewhere : ((∀ (_v45_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)), (((((_v45_index =
    _v40_index) → False) : Prop) → ((_v42_powers _v45_index) = rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) :
    Prop)), ((applyMonomial _v1_F _v2_ring _v39_width _v5_targetVariables _v41_images _v42_powers _v43_initial) = (mul _v1_F
    _v2_ring _v5_targetVariables (_v41_images _v40_index) _v43_initial))) : Prop)) : Prop)) : Prop)) : Prop)) : Prop)) => (fun
    (_v48_images : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v5_targetVariables)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v39_width))) => (fun (_v49_powers : (Monomial
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v39_width))) => (fun (_v50_initial : (Polynomial _v1_F
    _v5_targetVariables)) => (fun (_v51_atIndex : ((_v49_powers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width
    _v40_index)) = (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)))
    => (fun (_v53_elsewhere : ((∀ (_v52_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v39_width))), (((((_v52_index =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v40_index)) → False) : Prop) → ((_v49_powers _v52_index) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) : Prop)) : Prop)) => (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v54_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => ((applyMonomial _v1_F _v2_ring _v39_width _v5_targetVariables (fun
    (_v55_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)) => (_v48_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v55_index))) (fun (_v56_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)) => (_v49_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v56_index)))
    (@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v57_exponent :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (Polynomial _v1_F _v5_targetVariables)) _v50_initial (fun
    (_v58_priorExponent : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (fun (_v59_powered : (Polynomial _v1_F
    _v5_targetVariables)) => (mul _v1_F _v2_ring _v5_targetVariables (_v48_images
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) _v59_powered))) _v54_endpoint)) = (mul _v1_F _v2_ring
    _v5_targetVariables (_v48_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v40_index))
    _v50_initial))) (_v47_previous (fun (_v60_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)) =>
    (_v48_images (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v60_index))) (fun (_v61_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)) => (_v49_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v61_index))) _v50_initial _v51_atIndex (fun (_v62_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v39_width)) => (fun (_v63_different : (((_v62_index = _v40_index) → False)
    : Prop)) => (_v53_elsewhere (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v62_index) (fun (_v64_equal :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v62_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v40_index))) => (_v63_different
    (rdpc.MatrixMultiplicationExponent.FiniteData.finSucc_injective _v39_width _v62_index _v40_index _v64_equal)))))))
    (_v49_powers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat (_v49_powers (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v39_width)) (fun (_v65_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat _v65_endpoint (_v49_powers
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width)))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (_v53_elsewhere (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero
    _v39_width) (fun (_v66_equal : ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fzero _v39_width) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v39_width _v40_index))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.finZero_ne_succ _v39_width _v40_index _v66_equal)))))))))))))
    _v3_sourceVariables _v4_selected) _v6_images _v7_exponents _v8_initial _v9_atIndex _v11_elsewhere)

theorem basisMonomial_other (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_n)) (_v3_other : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    _v1_n)) (_v4_distinct : (((_v3_other = _v2_index) → False) : Prop)) : (((basisMonomial _v1_n _v2_index) _v3_other) =
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) :=
  (@Eq.ndrec Bool (monomialDecisionFlag ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v3_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n
    _v3_other) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index))) (fun (_v5_replacement : Bool) =>
    ((XMLPrimitives.ifThenElse (monomialDecisionFlag ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v3_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n
    _v3_other) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (XMLPrimitives.ifThenElse _v5_replacement
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl false (monomialDecisionFlag_false
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v3_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n
    _v3_other) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index)) (fun (_v6_sameValue :
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v3_other) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index))) => (_v4_distinct
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue_injective _v1_n _v3_other _v2_index _v6_sameValue)))))

theorem basisMonomial_self (_v1_n : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v2_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v1_n)) : (((basisMonomial _v1_n _v2_index) _v2_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) :=
  (@Eq.ndrec Bool (monomialDecisionFlag ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n
    _v2_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index))) (fun (_v3_replacement : Bool) =>
    ((XMLPrimitives.ifThenElse (monomialDecisionFlag ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n
    _v2_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index)))
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) = (XMLPrimitives.ifThenElse _v3_replacement
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))) rfl true ((And.right (monomialDecisionFlag_spec
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index) =
    (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index))
    (rdpc.MatrixMultiplicationExponent.FiniteData.natEqualityDecision (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n
    _v2_index) (rdpc.MatrixMultiplicationExponent.FiniteData.finValue _v1_n _v2_index)))) rfl))

theorem mul_one (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_p : (Polynomial _v1_F _v3_n)) : (PolynomialEq _v1_F _v2_ring _v3_n (mul
    _v1_F _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) _v4_p) :=
  (fun (_v5_exponents : (Monomial _v3_n)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (termCount _v1_F _v3_n _v4_p) (fun (_v6_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v4_p))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n (constant _v1_F
    _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (fun (_v7_unitTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_p) _v6_term) ((termPowers _v1_F _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v7_unitTerm)) _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_p) _v6_term)
    ((termCoefficients _v1_F _v3_n (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) _v7_unitTerm)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))))) (fun (_v8_replacement :
    _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (mul _v1_F _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v5_exponents) _v8_replacement)) (coefficient_mul _v1_F
    _v2_ring _v3_n _v4_p (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))
    _v5_exponents) (coefficient _v1_F _v2_ring _v3_n _v4_p _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_n _v4_p) (fun (_v9_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_p))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (fun (_v10_unitTerm :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_p) _v9_term) ((termPowers _v1_F _v3_n (constant _v1_F _v2_ring _v3_n
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v10_unitTerm)) _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_p) _v9_term)
    ((termCoefficients _v1_F _v3_n (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) _v10_unitTerm)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))))) (fun (_v11_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_p))) => (XMLPrimitives.ifThenElse (monomialEqual
    _v3_n ((termPowers _v1_F _v3_n _v4_p) _v11_term) _v5_exponents) ((termCoefficients _v1_F _v3_n _v4_p) _v11_term)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (fun (_v12_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v4_p))) => (@Eq.ndrec _v1_F
    (XMLPrimitives.ifThenElse (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v4_p) _v12_term) _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_p) _v12_term)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero
    _v1_F _v2_ring)) (fun (_v13_replacement : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_n (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) (fun (_v14_unitTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n (constant _v1_F
    _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))))) => (XMLPrimitives.ifThenElse
    (monomialEqual _v3_n (addMonomial _v3_n ((termPowers _v1_F _v3_n _v4_p) _v12_term) ((termPowers _v1_F _v3_n (constant _v1_F
    _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v14_unitTerm)) _v5_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_p) _v12_term)
    ((termCoefficients _v1_F _v3_n (constant _v1_F _v2_ring _v3_n (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) _v14_unitTerm)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))) _v13_replacement))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    ((termPowers _v1_F _v3_n _v4_p) _v12_term) _v5_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v4_p) _v12_term) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) (XMLPrimitives.ifThenElse (monomialEqual _v3_n
    ((termPowers _v1_F _v3_n _v4_p) _v12_term) _v5_exponents) ((termCoefficients _v1_F _v3_n _v4_p) _v12_term)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_p) _v12_term)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun (_v15_replacement : _v1_F) => (@Eq _v1_F ((fun
    (_v16_coefficient : _v1_F) => (XMLPrimitives.ifThenElse (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v4_p) _v12_term)
    _v5_exponents) _v16_coefficient (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v4_p) _v12_term)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) ((fun (_v17_coefficient : _v1_F) =>
    (XMLPrimitives.ifThenElse (monomialEqual _v3_n ((termPowers _v1_F _v3_n _v4_p) _v12_term) _v5_exponents) _v17_coefficient
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring))) _v15_replacement))) rfl ((termCoefficients _v1_F _v3_n
    _v4_p) _v12_term) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_F _v2_ring ((termCoefficients _v1_F _v3_n
    _v4_p) _v12_term))))))))

theorem substitute_variable (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_m : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m) _v3_n)) (_v6_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) : (PolynomialEq _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring
    _v3_n _v4_m _v5_images («variable» _v1_F _v2_ring _v3_n _v6_index)) (_v5_images _v6_index)) :=
  (fun (_v7_exponents : (Monomial _v4_m)) => (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v4_m (mul _v1_F _v2_ring _v4_m
    (_v5_images _v6_index) (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    _v7_exponents) (fun (_v8_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n
    _v4_m _v5_images («variable» _v1_F _v2_ring _v3_n _v6_index)) _v7_exponents) _v8_endpoint)) (@Eq.ndrec (Polynomial _v1_F
    _v4_m) (applyMonomial _v1_F _v2_ring _v3_n _v4_m _v5_images (basisMonomial _v3_n _v6_index) (constant _v1_F _v2_ring _v4_m
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) (fun (_v9_endpoint : (Polynomial _v1_F _v4_m)) => (@Eq
    _v1_F (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images («variable» _v1_F _v2_ring _v3_n
    _v6_index)) _v7_exponents) (coefficient _v1_F _v2_ring _v4_m _v9_endpoint _v7_exponents))) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F
    _v2_ring _v3_n _v4_m _v5_images (basisMonomial _v3_n _v6_index) (constant _v1_F _v2_ring _v4_m
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v7_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v10_endpoint : _v1_F) => (@Eq _v1_F (coefficient
    _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images («variable» _v1_F _v2_ring _v3_n _v6_index))
    _v7_exponents) _v10_endpoint)) (sumTerms_coefficient _v1_F _v2_ring _v4_m (termCount _v1_F _v3_n («variable» _v1_F _v2_ring
    _v3_n _v6_index)) (fun (_v11_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n («variable»
    _v1_F _v2_ring _v3_n _v6_index)))) => (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n
    («variable» _v1_F _v2_ring _v3_n _v6_index)) _v11_index) ((termCoefficients _v1_F _v3_n («variable» _v1_F _v2_ring _v3_n
    _v6_index)) _v11_index))) _v7_exponents) (coefficient _v1_F _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m
    _v5_images (basisMonomial _v3_n _v6_index) (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one
    _v1_F _v2_ring))) _v7_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (coefficient _v1_F
    _v2_ring _v4_m (applyMonomial _v1_F _v2_ring _v3_n _v4_m _v5_images (basisMonomial _v3_n _v6_index) (constant _v1_F _v2_ring
    _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring))) _v7_exponents))) (mul _v1_F _v2_ring _v4_m
    (_v5_images _v6_index) (constant _v1_F _v2_ring _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)))
    (applyMonomial_single _v1_F _v2_ring _v3_n _v6_index _v4_m _v5_images (basisMonomial _v3_n _v6_index) (constant _v1_F _v2_ring
    _v4_m (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (basisMonomial_self _v3_n _v6_index) (fun
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (fun (_v13_different : (((_v12_index = _v6_index) →
    False) : Prop)) => (basisMonomial_other _v3_n _v6_index _v12_index _v13_different))))) (coefficient _v1_F _v2_ring _v4_m
    (_v5_images _v6_index) _v7_exponents) ((mul_one _v1_F _v2_ring _v4_m (_v5_images _v6_index)) _v7_exponents)))

theorem substitute_add (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_m : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m) _v3_n)) (_v6_left : (Polynomial _v1_F _v3_n))
    (_v7_right : (Polynomial _v1_F _v3_n)) : (PolynomialEq _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images
    (add _v1_F _v2_ring _v3_n _v6_left _v7_right)) (add _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images
    _v6_left) (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v7_right))) :=
  (fun (_v8_exponents : (Monomial _v4_m)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v6_left) _v8_exponents) (coefficient
    _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v7_right) _v8_exponents)) (fun (_v9_endpoint : _v1_F)
    => (@Eq _v1_F (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images (add _v1_F _v2_ring _v3_n
    _v6_left _v7_right)) _v8_exponents) _v9_endpoint)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_n _v7_right) (fun (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v7_right))) => (coefficient _v1_F _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images
    ((termPowers _v1_F _v3_n _v7_right) _v10_index) ((termCoefficients _v1_F _v3_n _v7_right) _v10_index)) _v8_exponents))) (fun
    (_v11_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images (add
    _v1_F _v2_ring _v3_n _v6_left _v7_right)) _v8_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v6_left) _v8_exponents) _v11_endpoint)))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_left) (fun
    (_v12_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) => (coefficient _v1_F
    _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left) _v12_index)
    ((termCoefficients _v1_F _v3_n _v6_left) _v12_index)) _v8_exponents))) (fun (_v13_endpoint : _v1_F) => (@Eq _v1_F (coefficient
    _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images (add _v1_F _v2_ring _v3_n _v6_left _v7_right))
    _v8_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring _v13_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v7_right) (fun (_v14_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (coefficient _v1_F _v2_ring _v4_m
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v7_right) _v14_index) ((termCoefficients _v1_F
    _v3_n _v7_right) _v14_index)) _v8_exponents)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right))
    (fun (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right)))) => (xmlSumElim% ((fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) => (coefficient _v1_F _v2_ring _v4_m
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left) _v16_index) ((termCoefficients _v1_F
    _v3_n _v6_left) _v16_index)) _v8_exponents))) ((fun (_v17_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v7_right))) => (coefficient _v1_F _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images
    ((termPowers _v1_F _v3_n _v7_right) _v17_index) ((termCoefficients _v1_F _v3_n _v7_right) _v17_index)) _v8_exponents)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right)
    _v15_index))))) (fun (_v18_endpoint : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n
    _v4_m _v5_images (add _v1_F _v2_ring _v3_n _v6_left _v7_right)) _v8_exponents) _v18_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.add
    (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right)) (fun (_v19_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n
    _v6_left) (termCount _v1_F _v3_n _v7_right)))) => (coefficient _v1_F _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m
    _v5_images (xmlSumElim% ((fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v6_left))) => ((termPowers _v1_F _v3_n _v6_left) _v20_index))) ((fun (_v21_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => ((termPowers _v1_F _v3_n _v7_right)
    _v21_index))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v6_left) (termCount _v1_F
    _v3_n _v7_right) _v19_index))) (xmlSumElim% ((fun (_v22_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v6_left))) => ((termCoefficients _v1_F _v3_n _v6_left) _v22_index))) ((fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => ((termCoefficients _v1_F _v3_n
    _v7_right) _v23_index))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v6_left)
    (termCount _v1_F _v3_n _v7_right) _v19_index)))) _v8_exponents))) (fun (_v24_endpoint : _v1_F) => (@Eq _v1_F (coefficient
    _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images (add _v1_F _v2_ring _v3_n _v6_left _v7_right))
    _v8_exponents) _v24_endpoint)) (sumTerms_coefficient _v1_F _v2_ring _v4_m (termCount _v1_F _v3_n (add _v1_F _v2_ring _v3_n
    _v6_left _v7_right)) (fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n (add _v1_F
    _v2_ring _v3_n _v6_left _v7_right)))) => (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n (add
    _v1_F _v2_ring _v3_n _v6_left _v7_right)) _v25_index) ((termCoefficients _v1_F _v3_n (add _v1_F _v2_ring _v3_n _v6_left
    _v7_right)) _v25_index))) _v8_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right)) (fun
    (_v26_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount
    _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right)))) => (xmlSumElim% ((fun (_v27_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) => (coefficient _v1_F _v2_ring _v4_m
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left) _v27_index) ((termCoefficients _v1_F
    _v3_n _v6_left) _v27_index)) _v8_exponents))) ((fun (_v28_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v7_right))) => (coefficient _v1_F _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images
    ((termPowers _v1_F _v3_n _v7_right) _v28_index) ((termCoefficients _v1_F _v3_n _v7_right) _v28_index)) _v8_exponents)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right)
    _v26_index))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right)) (fun
    (_v29_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount
    _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right)))) => (coefficient _v1_F _v2_ring _v4_m (monomialImage _v1_F _v2_ring
    _v3_n _v4_m _v5_images (xmlSumElim% ((fun (_v30_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_n _v6_left))) => ((termPowers _v1_F _v3_n _v6_left) _v30_index))) ((fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => ((termPowers _v1_F _v3_n _v7_right)
    _v31_index))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v6_left) (termCount _v1_F
    _v3_n _v7_right) _v29_index))) (xmlSumElim% ((fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v6_left))) => ((termCoefficients _v1_F _v3_n _v6_left) _v32_index))) ((fun (_v33_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => ((termCoefficients _v1_F _v3_n
    _v7_right) _v33_index))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v6_left)
    (termCount _v1_F _v3_n _v7_right) _v29_index)))) _v8_exponents)) (fun (_v34_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n
    _v6_left) (termCount _v1_F _v3_n _v7_right)))) => (xmlSumElim% ((fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) => (coefficient _v1_F _v2_ring _v4_m
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left) _v35_index) ((termCoefficients _v1_F
    _v3_n _v6_left) _v35_index)) _v8_exponents))) ((fun (_v36_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v7_right))) => (coefficient _v1_F _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images
    ((termPowers _v1_F _v3_n _v7_right) _v36_index) ((termCoefficients _v1_F _v3_n _v7_right) _v36_index)) _v8_exponents)))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right)
    _v34_index)))) (fun (_v37_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right)))) =>
    (xmlSumRec% ((fun (_v40_side : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v6_left))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))))) => ((coefficient _v1_F
    _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images (xmlSumElim% ((fun (_v41_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) => ((termPowers _v1_F _v3_n _v6_left)
    _v41_index))) ((fun (_v42_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) =>
    ((termPowers _v1_F _v3_n _v7_right) _v42_index))) (_v40_side)) (xmlSumElim% ((fun (_v43_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) => ((termCoefficients _v1_F _v3_n
    _v6_left) _v43_index))) ((fun (_v44_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v7_right))) => ((termCoefficients _v1_F _v3_n _v7_right) _v44_index))) (_v40_side))) _v8_exponents) = (xmlSumElim% ((fun
    (_v45_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) => (coefficient _v1_F
    _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left) _v45_index)
    ((termCoefficients _v1_F _v3_n _v6_left) _v45_index)) _v8_exponents))) ((fun (_v46_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (coefficient _v1_F _v2_ring _v4_m
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v7_right) _v46_index) ((termCoefficients _v1_F
    _v3_n _v7_right) _v46_index)) _v8_exponents))) (_v40_side))))) ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit
    (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right) _v37_index)) ((fun (_v38_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) => rfl)) ((fun (_v39_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => rfl))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_n _v6_left) (fun (_v47_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v6_left))) => (coefficient _v1_F _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers
    _v1_F _v3_n _v6_left) _v47_index) ((termCoefficients _v1_F _v3_n _v6_left) _v47_index)) _v8_exponents)))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v7_right) (fun (_v48_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (coefficient _v1_F _v2_ring _v4_m
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v7_right) _v48_index) ((termCoefficients _v1_F
    _v3_n _v7_right) _v48_index)) _v8_exponents)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_finSumSplit _v1_F
    _v2_ring (termCount _v1_F _v3_n _v6_left) (termCount _v1_F _v3_n _v7_right) (fun (_v49_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) => (coefficient _v1_F _v2_ring _v4_m
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left) _v49_index) ((termCoefficients _v1_F
    _v3_n _v6_left) _v49_index)) _v8_exponents)) (fun (_v50_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v7_right))) => (coefficient _v1_F _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images
    ((termPowers _v1_F _v3_n _v7_right) _v50_index) ((termCoefficients _v1_F _v3_n _v7_right) _v50_index)) _v8_exponents))))
    (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v6_left) _v8_exponents) (@Eq.ndrec _v1_F
    (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v6_left) _v8_exponents) (fun
    (_v51_endpoint : _v1_F) => (@Eq _v1_F _v51_endpoint (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m
    _v5_images _v6_left) _v8_exponents))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F
    _v3_n _v6_left) (fun (_v52_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_left))) =>
    (coefficient _v1_F _v2_ring _v4_m (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left)
    _v52_index) ((termCoefficients _v1_F _v3_n _v6_left) _v52_index)) _v8_exponents))) (sumTerms_coefficient _v1_F _v2_ring _v4_m
    (termCount _v1_F _v3_n _v6_left) (fun (_v53_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v6_left))) => (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v6_left) _v53_index)
    ((termCoefficients _v1_F _v3_n _v6_left) _v53_index))) _v8_exponents))) (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F
    _v2_ring _v3_n _v4_m _v5_images _v7_right) _v8_exponents) (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F
    _v2_ring _v3_n _v4_m _v5_images _v7_right) _v8_exponents) (fun (_v54_endpoint : _v1_F) => (@Eq _v1_F _v54_endpoint
    (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v7_right) _v8_exponents))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v7_right) (fun (_v55_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (coefficient _v1_F _v2_ring _v4_m
    (monomialImage _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v7_right) _v55_index) ((termCoefficients _v1_F
    _v3_n _v7_right) _v55_index)) _v8_exponents))) (sumTerms_coefficient _v1_F _v2_ring _v4_m (termCount _v1_F _v3_n _v7_right)
    (fun (_v56_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v7_right))) => (monomialImage
    _v1_F _v2_ring _v3_n _v4_m _v5_images ((termPowers _v1_F _v3_n _v7_right) _v56_index) ((termCoefficients _v1_F _v3_n
    _v7_right) _v56_index))) _v8_exponents))) (coefficient _v1_F _v2_ring _v4_m (add _v1_F _v2_ring _v4_m (substitute _v1_F
    _v2_ring _v3_n _v4_m _v5_images _v6_left) (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v7_right)) _v8_exponents)
    (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v4_m (add _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images
    _v6_left) (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v7_right)) _v8_exponents) (fun (_v57_endpoint : _v1_F) => (@Eq
    _v1_F _v57_endpoint (coefficient _v1_F _v2_ring _v4_m (add _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m
    _v5_images _v6_left) (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v7_right)) _v8_exponents))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F
    _v2_ring _v3_n _v4_m _v5_images _v6_left) _v8_exponents) (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n
    _v4_m _v5_images _v7_right) _v8_exponents)) (coefficient_add _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m
    _v5_images _v6_left) (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images _v7_right) _v8_exponents))))

theorem substitute_constant (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_m : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v5_images :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m) _v3_n)) (_v6_value : _v1_F) : (PolynomialEq _v1_F
    _v2_ring _v4_m (substitute _v1_F _v2_ring _v3_n _v4_m _v5_images (constant _v1_F _v2_ring _v3_n _v6_value)) (constant _v1_F
    _v2_ring _v4_m _v6_value)) :=
  ((@rdpc.MatrixMultiplicationExponent.FiniteData.dttRec_Nat (fun (_v7_width : rdpc.MatrixMultiplicationExponent.FiniteData.Nat)
    => ((∀ (_v8_map : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m) _v7_width)), (PolynomialEq
    _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v7_width _v4_m _v8_map (constant _v1_F _v2_ring _v7_width _v6_value))
    (constant _v1_F _v2_ring _v4_m _v6_value))) : Prop)) (fun (_v9_emptyImages :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (fun (_v10_exponents : (Monomial _v4_m)) => (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (coefficient _v1_F _v2_ring _v4_m (constant _v1_F _v2_ring
    _v4_m _v6_value) _v10_exponents) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) (fun (_v11_endpoint :
    _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v4_m _v9_emptyImages (constant _v1_F _v2_ring
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero _v6_value)) _v10_exponents) _v11_endpoint)) (coefficient_add _v1_F
    _v2_ring _v4_m (constant _v1_F _v2_ring _v4_m _v6_value) (fromTerms _v1_F _v4_m
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (fun (_v12_emptyTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim (Monomial
    _v4_m) _v12_emptyTerm)) (fun (_v13_emptyTerm : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) => (rdpc.MatrixMultiplicationExponent.FiniteData.finZeroElim _v1_F
    _v13_emptyTerm))) _v10_exponents) (coefficient _v1_F _v2_ring _v4_m (constant _v1_F _v2_ring _v4_m _v6_value) _v10_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (coefficient _v1_F _v2_ring _v4_m (constant _v1_F
    _v2_ring _v4_m _v6_value) _v10_exponents))))) (fun (_v14_previousWidth : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) =>
    (fun (_v16_constantTail : ((∀ (_v15_map : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m)
    _v14_previousWidth)), (PolynomialEq _v1_F _v2_ring _v4_m (substitute _v1_F _v2_ring _v14_previousWidth _v4_m _v15_map
    (constant _v1_F _v2_ring _v14_previousWidth _v6_value)) (constant _v1_F _v2_ring _v4_m _v6_value))) : Prop)) => (fun
    (_v17_imagesAtSuccessor : (rdpc.MatrixMultiplicationExponent.FiniteData.Array (Polynomial _v1_F _v4_m)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ _v14_previousWidth))) => (_v16_constantTail (fun
    (_v18_previousCoordinate : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v14_previousWidth)) => (_v17_imagesAtSuccessor
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin.fsucc _v14_previousWidth _v18_previousCoordinate))))))) _v3_n) _v5_images)

theorem neg_congr (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_value : (Polynomial _v1_F _v3_n)) (_v5_valuePrime : (Polynomial _v1_F
    _v3_n)) (_v6_agreement : (PolynomialEq _v1_F _v2_ring _v3_n _v4_value _v5_valuePrime)) : (PolynomialEq _v1_F _v2_ring _v3_n
    (neg _v1_F _v2_ring _v3_n _v4_value) (neg _v1_F _v2_ring _v3_n _v5_valuePrime)) :=
  (fun (_v7_exponents : (Monomial _v3_n)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring
    (coefficient _v1_F _v2_ring _v3_n _v5_valuePrime _v7_exponents)) (fun (_v8_replacement : _v1_F) => (@Eq _v1_F (coefficient
    _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n _v4_value) _v7_exponents) _v8_replacement)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_value
    _v7_exponents)) (fun (_v9_replacement : _v1_F) => (@Eq _v1_F (coefficient _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n
    _v4_value) _v7_exponents) _v9_replacement)) (coefficient_neg _v1_F _v2_ring _v3_n _v4_value _v7_exponents)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v5_valuePrime
    _v7_exponents)) (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_n _v4_value _v7_exponents) (fun (_v10_replacement : _v1_F) =>
    (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v4_value
    _v7_exponents)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring _v10_replacement))) rfl (coefficient _v1_F
    _v2_ring _v3_n _v5_valuePrime _v7_exponents) (_v6_agreement _v7_exponents))) (coefficient _v1_F _v2_ring _v3_n (neg _v1_F
    _v2_ring _v3_n _v5_valuePrime) _v7_exponents) (@Eq.ndrec _v1_F (coefficient _v1_F _v2_ring _v3_n (neg _v1_F _v2_ring _v3_n
    _v5_valuePrime) _v7_exponents) (fun (_v11_replacement : _v1_F) => (@Eq _v1_F _v11_replacement (coefficient _v1_F _v2_ring
    _v3_n (neg _v1_F _v2_ring _v3_n _v5_valuePrime) _v7_exponents))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg
    _v1_F _v2_ring (coefficient _v1_F _v2_ring _v3_n _v5_valuePrime _v7_exponents)) (coefficient_neg _v1_F _v2_ring _v3_n
    _v5_valuePrime _v7_exponents))))

def evaluate (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_n)) (_v5_p : (Polynomial _v1_F _v3_n)) : _v1_F :=
  (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_p) (fun (_v6_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_p))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_p) _v6_term)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v7_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v7_variable) (((termPowers _v1_F _v3_n _v5_p) _v6_term) _v7_variable)))))))

theorem evaluate_add (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_n)) (_v5_left : (Polynomial _v1_F _v3_n)) (_v6_right : (Polynomial _v1_F _v3_n)) : ((evaluate _v1_F _v2_ring _v3_n
    _v4_values (add _v1_F _v2_ring _v3_n _v5_left _v6_right)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F
    _v2_ring (evaluate _v1_F _v2_ring _v3_n _v4_values _v5_left) (evaluate _v1_F _v2_ring _v3_n _v4_values _v6_right))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)) (fun
    (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount
    _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)))) => (xmlSumElim% ((fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) _v8_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v9_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v9_variable) (((termPowers _v1_F _v3_n _v5_left) _v8_index) _v9_variable))))))) ((fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) _v10_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v11_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v11_variable) (((termPowers _v1_F _v3_n _v6_right) _v10_index) _v11_variable)))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)
    _v7_index))))) (fun (_v12_replacement : _v1_F) => (@Eq _v1_F (evaluate _v1_F _v2_ring _v3_n _v4_values (add _v1_F _v2_ring
    _v3_n _v5_left _v6_right)) _v12_replacement)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)) (fun
    (_v13_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount
    _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n (add _v1_F _v2_ring _v3_n _v5_left _v6_right)) _v13_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v14_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v14_variable) (((termPowers _v1_F _v3_n (add _v1_F _v2_ring _v3_n _v5_left _v6_right)) _v13_index)
    _v14_variable)))))) (fun (_v15_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)))) =>
    (xmlSumElim% ((fun (_v16_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) _v16_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v17_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v17_variable) (((termPowers _v1_F _v3_n _v5_left) _v16_index) _v17_variable))))))) ((fun (_v18_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) _v18_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v19_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v19_variable) (((termPowers _v1_F _v3_n _v6_right) _v18_index) _v19_variable)))))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)
    _v15_index)))) (fun (_v20_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.add (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)))) =>
    (xmlSumRec% ((fun (_v23_side : (xmlCoproduct% ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v5_left))) ((rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))) =>
    ((rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (xmlSumElim% ((fun (_v24_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) => ((termCoefficients _v1_F _v3_n
    _v5_left) _v24_index))) ((fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v6_right))) => ((termCoefficients _v1_F _v3_n _v6_right) _v25_index))) (_v23_side))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v26_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v26_variable) ((xmlSumElim% ((fun (_v27_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => ((termPowers _v1_F _v3_n _v5_left) _v27_index))) ((fun (_v28_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))) => ((termPowers _v1_F _v3_n _v6_right)
    _v28_index))) (_v23_side)) _v26_variable))))) = (xmlSumElim% ((fun (_v29_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) _v29_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v30_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v30_variable) (((termPowers _v1_F _v3_n _v5_left) _v29_index) _v30_variable))))))) ((fun (_v31_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) _v31_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v32_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v32_variable) (((termPowers _v1_F _v3_n _v6_right) _v31_index) _v32_variable))))))) (_v23_side)))))
    ((rdpc.MatrixMultiplicationExponent.FiniteData.finSumSplit (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)
    _v20_index)) ((fun (_v21_leftIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    rfl)) ((fun (_v22_rightIndex : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))) =>
    rfl))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (evaluate _v1_F _v2_ring _v3_n _v4_values
    _v5_left) (evaluate _v1_F _v2_ring _v3_n _v4_values _v6_right))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_finSumSplit _v1_F _v2_ring (termCount _v1_F _v3_n _v5_left) (termCount
    _v1_F _v3_n _v6_right) (fun (_v33_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left)))
    => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) _v33_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v34_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v34_variable) (((termPowers _v1_F _v3_n _v5_left) _v33_index) _v34_variable)))))) (fun (_v35_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) _v35_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v36_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v36_variable) (((termPowers _v1_F _v3_n _v6_right) _v35_index) _v36_variable))))))))

theorem evaluate_constant (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_n)) (_v5_value : _v1_F) : ((evaluate _v1_F _v2_ring _v3_n _v4_values (constant _v1_F _v2_ring _v3_n _v5_value)) =
    _v5_value) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_value
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (fun (_v6_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring _v5_value (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v7_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v6_transported)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_value
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v8_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) (fun (_v9_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_value
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v10_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.zero _v1_F _v2_ring)) _v9_transported))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring _v5_value (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v11_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_value
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v12_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring))) (fun (_v13_transported : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    _v5_value (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v14_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v5_value _v13_transported))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_const_one _v1_F _v2_ring _v3_n))) _v5_value
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_one _v1_F _v2_ring _v5_value))

theorem evaluate_mul (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_n)) (_v5_left : (Polynomial _v1_F _v3_n)) (_v6_right : (Polynomial _v1_F _v3_n)) : ((evaluate _v1_F _v2_ring _v3_n
    _v4_values (mul _v1_F _v2_ring _v3_n _v5_left _v6_right)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (evaluate _v1_F _v2_ring _v3_n _v4_values _v5_left) (evaluate _v1_F _v2_ring _v3_n _v4_values _v6_right))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_right) (fun
    (_v7_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (evaluate _v1_F _v2_ring _v3_n _v4_values _v5_left)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) _v7_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v8_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v8_variable) (((termPowers _v1_F _v3_n _v6_right) _v7_index) _v8_variable)))))))) (fun (_v9_endpoint :
    _v1_F) => (@Eq _v1_F (evaluate _v1_F _v2_ring _v3_n _v4_values (mul _v1_F _v2_ring _v3_n _v5_left _v6_right)) _v9_endpoint))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_right) (fun
    (_v10_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_left) (fun (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) _v11_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F
    _v2_ring _v3_n (fun (_v12_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v12_variable) (((termPowers _v1_F _v3_n
    _v5_left) _v11_index) _v12_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) _v10_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring
    _v3_n (fun (_v13_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v13_variable) (((termPowers _v1_F _v3_n
    _v6_right) _v10_index) _v13_variable)))))))))) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F (evaluate _v1_F _v2_ring _v3_n
    _v4_values (mul _v1_F _v2_ring _v3_n _v5_left _v6_right)) _v14_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)) (fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v16_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v15_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v17_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v17_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v18_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v15_index))) _v17_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v19_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v15_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v20_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v20_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v21_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v15_index))) _v20_variable)))))))) (fun (_v22_endpoint : _v1_F) => (@Eq _v1_F (evaluate _v1_F _v2_ring _v3_n
    _v4_values (mul _v1_F _v2_ring _v3_n _v5_left _v6_right)) _v22_endpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.FiniteData.mul
    (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)) (fun (_v23_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right)))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n (mul _v1_F _v2_ring _v3_n _v5_left _v6_right)) _v23_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v24_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v24_variable) (((termPowers _v1_F _v3_n (mul _v1_F _v2_ring _v3_n _v5_left _v6_right)) _v23_index)
    _v24_variable)))))) (fun (_v25_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v26_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v25_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v27_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v27_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v28_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v25_index))) _v27_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v29_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v25_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v30_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v30_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v31_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v25_index))) _v30_variable))))))) (fun (_v32_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right)))) =>
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v33_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v34_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v35_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v35_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v36_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v35_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v37_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v37_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v38_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v37_variable)))))) (fun (_v39_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v40_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v41_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v42_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v42_variable) ((addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v43_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v44_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) _v42_variable))))) _v39_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v45_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v45_variable) ((addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v46_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v47_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) _v45_variable)))) (fun (_v48_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v49_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v50_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v51_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v51_variable) ((addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v52_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v53_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) _v51_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v54_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v55_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) _v48_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v56_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v56_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v57_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v56_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v58_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v58_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v59_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v58_variable))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F
    _v2_ring _v3_n (fun (_v60_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v60_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v61_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v60_variable)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values
    _v60_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v62_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v60_variable))))) (fun (_v63_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v64_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v64_variable) ((addMonomial _v3_n ((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v65_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v66_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) _v64_variable)))) _v63_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_congr _v1_F
    _v2_ring _v3_n (fun (_v67_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v67_variable) ((addMonomial _v3_n
    ((termPowers _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v68_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v69_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) _v67_variable))) (fun (_v70_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v70_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v71_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v70_variable)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values
    _v70_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v72_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v70_variable)))) (fun (_v73_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_add _v1_F _v2_ring (_v4_values _v73_variable) (((termPowers _v1_F _v3_n
    _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v74_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v73_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v75_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v73_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v76_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v76_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v77_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v76_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v78_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v78_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v79_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v78_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_mul _v1_F _v2_ring _v3_n
    (fun (_v80_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v80_variable) (((termPowers _v1_F _v3_n
    _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v81_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v80_variable))) (fun (_v82_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v82_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v83_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v82_variable)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v84_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v85_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v85_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v86_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v85_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v87_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v88_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v88_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v89_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v88_variable)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v90_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v91_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v91_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v92_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v91_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v93_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v94_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v94_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v95_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v94_variable))))))) (fun (_v96_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v97_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v98_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v99_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v99_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v100_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v99_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v101_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v101_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v102_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v101_variable)))))) _v96_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v103_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_n (fun (_v104_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v104_variable) (((termPowers _v1_F _v3_n
    _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v105_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v104_variable)))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v106_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v107_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v107_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v108_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v107_variable)))))) (fun (_v109_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v110_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v111_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v112_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v112_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v113_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v112_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v114_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v114_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v115_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v114_variable)))))) _v109_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v116_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v117_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v118_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v118_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v119_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v118_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v120_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v120_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v121_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v120_variable)))))) (fun (_v122_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v123_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v124_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v125_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v125_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v126_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v125_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v127_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v127_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v128_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v127_variable)))))) _v122_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v129_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v130_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v131_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v131_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v132_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v131_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v133_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v133_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v134_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v133_variable))))))) (fun (_v135_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v136_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v137_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v138_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v138_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v139_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v138_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v140_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v140_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v141_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v140_variable)))))) _v135_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc
    _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v142_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v143_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v144_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v144_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v145_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v144_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v146_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v146_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v147_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v146_variable)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v148_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v149_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v150_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v150_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v151_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v150_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v152_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v152_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v153_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v152_variable)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v154_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v155_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v155_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v156_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v155_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v157_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v157_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v158_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v157_variable)))))) (fun (_v159_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v160_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v161_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v162_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v162_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v163_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v162_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v164_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v164_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v165_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v164_variable))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v166_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v159_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v167_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v168_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v168_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v169_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v168_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v170_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v170_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v171_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v170_variable))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right)
    (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v172_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v173_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v173_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v174_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v173_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v175_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v175_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v176_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v175_variable))))) (fun (_v177_endpoint : _v1_F) => (@Eq _v1_F _v177_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v178_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v179_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v179_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v180_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v179_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v181_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v181_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v182_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v181_variable))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v183_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v184_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v184_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v185_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v184_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v186_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v186_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v187_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v186_variable)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v188_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v189_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v189_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v190_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v189_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v191_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v191_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v192_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v191_variable)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v193_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_n (fun (_v194_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v194_variable) (((termPowers _v1_F _v3_n
    _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v195_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v194_variable)))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v196_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v197_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v197_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v198_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v197_variable)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v199_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v200_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v200_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v201_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v200_variable))))) (fun (_v202_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v203_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v204_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v205_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v205_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v206_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v205_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v207_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v207_variable) (((termPowers _v1_F _v3_n
    _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v208_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v207_variable)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v209_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v202_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v210_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v210_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v211_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v210_variable)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v212_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v212_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v213_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v212_variable)))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v214_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_comm _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v215_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v216_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v216_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v217_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v216_variable))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v218_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v219_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v219_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v220_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v219_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v221_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v222_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v222_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v223_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v222_variable))))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v224_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v224_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v225_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v224_variable)))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v226_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v227_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v227_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v228_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v227_variable))))) (fun (_v229_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v230_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_n (fun (_v231_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v231_variable) (((termPowers _v1_F _v3_n
    _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v232_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v231_variable)))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v233_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v234_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v234_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v235_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v234_variable)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v236_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v229_endpoint))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v237_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v237_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v238_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v237_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v239_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v240_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v240_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v241_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v240_variable)))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v242_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v242_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v243_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v242_variable)))) ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v244_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v245_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v245_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v246_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v245_variable))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v247_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v248_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v248_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v249_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v248_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v250_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v251_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v251_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v252_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v251_variable)))))) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left)
    (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v253_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v254_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v254_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v255_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v254_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v256_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v257_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v257_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v258_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v257_variable)))))) (fun (_v259_endpoint : _v1_F) => (@Eq _v1_F _v259_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v260_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v261_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v261_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v262_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v261_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v263_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v264_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v264_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v265_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v264_variable)))))))) rfl (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v266_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v267_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v267_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v268_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v267_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v269_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v270_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v270_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v271_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v270_variable))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_assoc _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v5_left) (PSigma.fst (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v272_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v273_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v273_variable) (((termPowers _v1_F _v3_n _v5_left) (PSigma.fst
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v274_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v273_variable)))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) (PSigma.snd (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n
    _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma (fun (_v275_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v5_left))) => (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v276_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v276_variable) (((termPowers _v1_F _v3_n _v6_right) (PSigma.snd
    (rdpc.MatrixMultiplicationExponent.FiniteData.equivTo (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (rdpc.MatrixMultiplicationExponent.FiniteData.mul (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right))) (PSigma
    (fun (_v277_first : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))))
    (rdpc.MatrixMultiplicationExponent.FiniteData.finProductEquiv (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n
    _v6_right)) _v32_index))) _v276_variable))))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (termCount _v1_F _v3_n _v6_right) (fun (_v278_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v6_right))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_left) (fun
    (_v279_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) _v279_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F
    _v2_ring _v3_n (fun (_v280_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v280_variable) (((termPowers _v1_F _v3_n
    _v5_left) _v279_index) _v280_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) _v278_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring
    _v3_n (fun (_v281_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v281_variable) (((termPowers _v1_F _v3_n
    _v6_right) _v278_index) _v281_variable)))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_finProductEquiv _v1_F
    _v2_ring (termCount _v1_F _v3_n _v5_left) (termCount _v1_F _v3_n _v6_right) (fun (_v282_first :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) => (fun (_v283_second :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) _v282_first) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F
    _v2_ring _v3_n (fun (_v284_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v284_variable) (((termPowers _v1_F _v3_n
    _v5_left) _v282_first) _v284_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) _v283_second) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring
    _v3_n (fun (_v285_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v285_variable) (((termPowers _v1_F _v3_n
    _v6_right) _v283_second) _v285_variable)))))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring
    (termCount _v1_F _v3_n _v6_right) (fun (_v286_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v6_right))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (evaluate _v1_F _v2_ring _v3_n _v4_values
    _v5_left) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right)
    _v286_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v287_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v287_variable) (((termPowers _v1_F _v3_n _v6_right) _v286_index) _v287_variable))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F _v2_ring (termCount _v1_F _v3_n _v6_right) (fun (_v288_index
    : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_left) (fun (_v289_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) _v289_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F
    _v2_ring _v3_n (fun (_v290_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v290_variable) (((termPowers _v1_F _v3_n
    _v5_left) _v289_index) _v290_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) _v288_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring
    _v3_n (fun (_v291_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v291_variable) (((termPowers _v1_F _v3_n
    _v6_right) _v288_index) _v291_variable))))))))) (fun (_v292_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin
    (termCount _v1_F _v3_n _v6_right))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (evaluate _v1_F
    _v2_ring _v3_n _v4_values _v5_left) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients
    _v1_F _v3_n _v6_right) _v292_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun
    (_v293_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v293_variable) (((termPowers _v1_F _v3_n
    _v6_right) _v292_index) _v293_variable))))))) (fun (_v294_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v6_right))) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (evaluate
    _v1_F _v2_ring _v3_n _v4_values _v5_left) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) _v294_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring
    _v3_n (fun (_v295_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v295_variable) (((termPowers _v1_F _v3_n
    _v6_right) _v294_index) _v295_variable)))))) (fun (_v296_endpoint : _v1_F) => (@Eq _v1_F _v296_endpoint
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (evaluate _v1_F _v2_ring _v3_n _v4_values _v5_left)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) _v294_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v297_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v297_variable) (((termPowers _v1_F _v3_n _v6_right) _v294_index) _v297_variable)))))))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_left) (fun (_v298_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_left))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_left) _v298_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F
    _v2_ring _v3_n (fun (_v299_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v299_variable) (((termPowers _v1_F _v3_n
    _v5_left) _v298_index) _v299_variable))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    ((termCoefficients _v1_F _v3_n _v6_right) _v294_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring
    _v3_n (fun (_v300_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v300_variable) (((termPowers _v1_F _v3_n
    _v6_right) _v294_index) _v300_variable)))))))) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_mul _v1_F _v2_ring
    (termCount _v1_F _v3_n _v5_left) (fun (_v301_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n
    _v5_left))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_left)
    _v301_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v302_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v302_variable) (((termPowers _v1_F _v3_n _v5_left) _v301_index) _v302_variable))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) _v294_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v303_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v303_variable) (((termPowers _v1_F _v3_n _v6_right) _v294_index) _v303_variable))))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (evaluate _v1_F _v2_ring _v3_n _v4_values _v5_left)
    (evaluate _v1_F _v2_ring _v3_n _v4_values _v6_right)) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul
    _v1_F _v2_ring (evaluate _v1_F _v2_ring _v3_n _v4_values _v5_left) (evaluate _v1_F _v2_ring _v3_n _v4_values _v6_right)) (fun
    (_v304_endpoint : _v1_F) => (@Eq _v1_F _v304_endpoint (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (evaluate _v1_F _v2_ring _v3_n _v4_values _v5_left) (evaluate _v1_F _v2_ring _v3_n _v4_values _v6_right)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_right) (fun (_v305_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v6_right))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (evaluate _v1_F _v2_ring _v3_n _v4_values _v5_left)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v6_right) _v305_index)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v306_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v306_variable) (((termPowers _v1_F _v3_n _v6_right) _v305_index) _v306_variable))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul_sum _v1_F _v2_ring (termCount _v1_F _v3_n _v6_right) (evaluate _v1_F
    _v2_ring _v3_n _v4_values _v5_left) (fun (_v307_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F
    _v3_n _v6_right))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n
    _v6_right) _v307_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v308_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v308_variable) (((termPowers _v1_F _v3_n _v6_right) _v307_index) _v308_variable)))))))))

theorem evaluate_neg (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_n)) (_v5_value : (Polynomial _v1_F _v3_n)) : ((evaluate _v1_F _v2_ring _v3_n _v4_values (neg _v1_F _v2_ring _v3_n
    _v5_value)) = (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (evaluate _v1_F _v2_ring _v3_n _v4_values
    _v5_value))) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_value) (fun
    (_v6_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_value))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_value) _v6_term) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F
    _v2_ring _v3_n (fun (_v7_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v7_variable) (((termPowers _v1_F _v3_n
    _v5_value) _v6_term) _v7_variable)))))))) (fun (_v8_transported : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F _v2_ring (termCount _v1_F _v3_n _v5_value) (fun (_v9_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_value))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_value) _v9_term)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F
    _v2_ring _v3_n (fun (_v10_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v10_variable) (((termPowers _v1_F _v3_n
    _v5_value) _v9_term) _v10_variable))))))) _v8_transported)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_congr _v1_F
    _v2_ring (termCount _v1_F _v3_n _v5_value) (fun (_v11_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v5_value))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_value) _v11_term))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v12_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v12_variable) (((termPowers _v1_F _v3_n _v5_value) _v11_term) _v12_variable)))))) (fun (_v13_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_value))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F
    _v2_ring ((termCoefficients _v1_F _v3_n _v5_value) _v13_term) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F
    _v2_ring _v3_n (fun (_v14_variable : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v14_variable) (((termPowers _v1_F _v3_n
    _v5_value) _v13_term) _v14_variable))))))) (fun (_v15_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v5_value))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg_mul _v1_F _v2_ring ((termCoefficients _v1_F
    _v3_n _v5_value) _v15_term) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v16_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v16_variable) (((termPowers _v1_F _v3_n _v5_value) _v15_term) _v16_variable)))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.neg _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum _v1_F
    _v2_ring (termCount _v1_F _v3_n _v5_value) (fun (_v17_term : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount
    _v1_F _v3_n _v5_value))) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n
    _v5_value) _v17_term) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v18_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v18_variable) (((termPowers _v1_F _v3_n _v5_value) _v17_term) _v18_variable))))))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.sum_neg _v1_F _v2_ring (termCount _v1_F _v3_n _v5_value) (fun (_v19_term :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin (termCount _v1_F _v3_n _v5_value))) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring ((termCoefficients _v1_F _v3_n _v5_value) _v19_term)
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v20_variable :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v20_variable) (((termPowers _v1_F _v3_n _v5_value) _v19_term) _v20_variable))))))))

theorem evaluate_variable (_v1_F : Type) (_v2_ring : (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.CommRing _v1_F)) (_v3_n :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) (_v4_values : (rdpc.MatrixMultiplicationExponent.FiniteData.Array _v1_F
    _v3_n)) (_v5_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) : ((evaluate _v1_F _v2_ring _v3_n _v4_values
    («variable» _v1_F _v2_ring _v3_n _v5_index)) = (_v4_values _v5_index)) :=
  (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod
    _v1_F _v2_ring _v3_n (fun (_v6_index : (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) =>
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v6_index) ((basisMonomial _v3_n _v5_index)
    _v6_index))))) (fun (_v7_endpoint : _v1_F) => (@Eq _v1_F (evaluate _v1_F _v2_ring _v3_n _v4_values («variable» _v1_F _v2_ring
    _v3_n _v5_index)) _v7_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.add_zero _v1_F _v2_ring
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v8_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v8_index) ((basisMonomial _v3_n _v5_index) _v8_index)))))) (_v4_values _v5_index) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (_v4_values _v5_index)) (fun (_v9_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v10_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v10_index) ((basisMonomial _v3_n _v5_index) _v10_index))))) _v9_endpoint)) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v11_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v11_index) ((basisMonomial _v3_n _v5_index) _v11_index)))) (fun (_v12_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v13_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v13_index) ((basisMonomial _v3_n _v5_index) _v13_index)))))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) _v12_endpoint))) rfl (_v4_values _v5_index) (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow
    _v1_F _v2_ring (_v4_values _v5_index) ((basisMonomial _v3_n _v5_index) _v5_index)) (fun (_v14_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod _v1_F _v2_ring _v3_n (fun (_v15_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v15_index) ((basisMonomial _v3_n _v5_index) _v15_index)))) _v14_endpoint))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.prod_single _v1_F _v2_ring _v3_n _v5_index (fun (_v16_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v16_index) ((basisMonomial _v3_n _v5_index) _v16_index))) (fun (_v17_index :
    (rdpc.MatrixMultiplicationExponent.FiniteData.Fin _v3_n)) => (fun (_v18_distinct : (((_v17_index = _v5_index) → False) :
    Prop)) => (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v17_index)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v19_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v17_index) ((basisMonomial _v3_n _v5_index)
    _v17_index)) _v19_endpoint)) (@Eq.ndrec rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((basisMonomial _v3_n _v5_index)
    _v17_index) (fun (_v20_endpoint : rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v17_index) ((basisMonomial _v3_n _v5_index)
    _v17_index)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v17_index) _v20_endpoint))) rfl
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero (basisMonomial_other _v3_n _v5_index _v17_index _v18_distinct))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_zero
    _v1_F _v2_ring (_v4_values _v17_index)))))) (_v4_values _v5_index) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v5_index)
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)) (fun
    (_v21_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values
    _v5_index) ((basisMonomial _v3_n _v5_index) _v5_index)) _v21_endpoint)) (@Eq.ndrec
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat ((basisMonomial _v3_n _v5_index) _v5_index) (fun (_v22_endpoint :
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v5_index) ((basisMonomial _v3_n _v5_index) _v5_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v5_index) _v22_endpoint))) rfl
    (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero)
    (basisMonomial_self _v3_n _v5_index)) (_v4_values _v5_index) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v5_index) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v4_values _v5_index)) (fun
    (_v23_endpoint : _v1_F) => (@Eq _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values
    _v5_index) (rdpc.MatrixMultiplicationExponent.FiniteData.Nat.succ rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero))
    _v23_endpoint)) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_succ _v1_F _v2_ring (_v4_values _v5_index)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v4_values _v5_index) (@Eq.ndrec _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F
    _v2_ring) (_v4_values _v5_index)) (fun (_v24_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v5_index) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v4_values _v5_index)) _v24_endpoint))
    (@Eq.ndrec _v1_F (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F _v2_ring (_v4_values _v5_index)
    rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (fun (_v25_endpoint : _v1_F) => (@Eq _v1_F
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow _v1_F
    _v2_ring (_v4_values _v5_index) rdpc.MatrixMultiplicationExponent.FiniteData.Nat.zero) (_v4_values _v5_index))
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.mul _v1_F _v2_ring _v25_endpoint (_v4_values _v5_index)))) rfl
    (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one _v1_F _v2_ring) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.pow_zero
    _v1_F _v2_ring (_v4_values _v5_index))) (_v4_values _v5_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F
    _v2_ring (_v4_values _v5_index))))))) (_v4_values _v5_index) (rdpc.MatrixMultiplicationExponent.ScalarAlgebra.one_mul _v1_F
    _v2_ring (_v4_values _v5_index))))

end rdpc.MatrixMultiplicationExponent.PolynomialAlgebra

end
